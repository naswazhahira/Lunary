import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'cloud_sync.dart';

/// Satu sumber untuk foto profil. Layar mana pun bisa mendengarkan [path]
/// lewat ValueListenableBuilder, jadi semua ikut berubah saat foto diganti.
/// Salinan kecilnya ikut disimpan di Firestore (profile.photoB64), gratis.
class ProfilePhotoStore {
  ProfilePhotoStore._();

  /// Path foto akun yang sedang aktif (null = belum ada foto).
  static final ValueNotifier<String?> path = ValueNotifier<String?>(null);

  /// Batas aman ukuran foto yang dikirim ke cloud (dokumen Firestore maks 1 MB).
  static const int _maxCloudBytes = 150 * 1024;

  static String _key(String account) => 'profile_photo_${account.toLowerCase()}';

  static bool _isGuest(String account) => account.toLowerCase() == 'guest';

  /// Panggil setelah login atau saat akun aktif berubah.
  static Future<void> load(String account) async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_key(account));
    if (saved != null && await File(saved).exists()) {
      path.value = saved;
    } else {
      path.value = null;
    }
  }

  /// Salin foto ke penyimpanan aplikasi (supaya tidak hilang saat cache dibersihkan),
  /// simpan path-nya untuk akun ini, lalu kirim ke cloud.
  static Future<void> save(String account, String sourcePath) async {
    final prefs = await SharedPreferences.getInstance();
    final dir = await getApplicationDocumentsDirectory();
    final ext = sourcePath.contains('.') ? sourcePath.split('.').last : 'jpg';
    final dest = '${dir.path}/profile_${DateTime.now().millisecondsSinceEpoch}.$ext';
    await File(sourcePath).copy(dest);

    // Hapus foto lama milik akun ini
    final old = prefs.getString(_key(account));
    if (old != null && old != dest) {
      final f = File(old);
      if (await f.exists()) await f.delete();
    }

    await prefs.setString(_key(account), dest);
    path.value = dest;
    await _pushToCloud(account, dest);
  }

  static Future<void> remove(String account) async {
    final prefs = await SharedPreferences.getInstance();
    final old = prefs.getString(_key(account));
    if (old != null) {
      final f = File(old);
      if (await f.exists()) await f.delete();
    }
    await prefs.remove(_key(account));
    path.value = null;
    await _pushToCloud(account, null);
  }

  /// Pindahkan foto ke akun baru (dipakai saat email diubah).
  static Future<void> move(String from, String to) async {
    if (from.toLowerCase() == to.toLowerCase()) return;
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_key(from));
    if (saved == null) return;
    await prefs.setString(_key(to), saved);
    await prefs.remove(_key(from));
    // path.value tidak berubah: file yang sama, hanya kuncinya yang pindah
  }

  /// Dipakai saat logout: kosongkan tampilan, file tetap ada untuk login berikutnya.
  static void clearMemory() => path.value = null;

  /// Panggil setelah CloudSync.pullAll saat login.
  /// Kalau di cloud ada foto, pulihkan ke perangkat ini. Kalau cloud belum punya
  /// tapi perangkat punya, kirim foto perangkat ke cloud.
  static Future<void> restoreFromCloud(String account) async {
    if (_isGuest(account)) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final b64 = CloudSync.profile?['photoB64'];

      if (b64 is String && b64.isNotEmpty) {
        final bytes = base64Decode(b64);
        final dir = await getApplicationDocumentsDirectory();
        final dest = '${dir.path}/profile_${DateTime.now().millisecondsSinceEpoch}.jpg';
        await File(dest).writeAsBytes(bytes);

        final old = prefs.getString(_key(account));
        if (old != null && old != dest) {
          final f = File(old);
          if (await f.exists()) await f.delete();
        }
        await prefs.setString(_key(account), dest);
        path.value = dest;
      } else {
        final saved = prefs.getString(_key(account));
        if (saved != null && await File(saved).exists()) {
          await _pushToCloud(account, saved);
        }
      }
    } catch (_) {
      // Gagal memulihkan foto tidak boleh menggagalkan login
    }
  }

  /// [filePath] null = hapus foto di cloud.
  static Future<void> _pushToCloud(String account, String? filePath) async {
    if (_isGuest(account)) return;
    try {
      if (filePath == null) {
        CloudSync.pushProfile({'photoB64': null});
        return;
      }
      final bytes = await File(filePath).readAsBytes();
      if (bytes.length > _maxCloudBytes) return; // terlalu besar, jangan kirim
      CloudSync.pushProfile({'photoB64': base64Encode(bytes)});
    } catch (_) {}
  }
}