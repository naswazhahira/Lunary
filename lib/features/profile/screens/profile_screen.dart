import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../core/providers/locale_controller.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/providers/cycle_provider.dart';
import '../../../core/localization/app_strings.dart';
import 'login_screen.dart';
import 'cycle_type_screen.dart';
import '../../app_settings_screen.dart';
import '../../../core/routing/app_navigation.dart';
import '../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../core/services/reminder_service.dart';
import '../../../core/services/cycle_settings.dart';
import '../../reports/screens/reports_screen.dart';
import '../../../core/services/tracker_store.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/services/cloud_sync.dart';
import '../../../core/services/profile_photo_store.dart';

enum ProfileSubPage { main, editProfile, cycleSettings, reminders, privacySettings, help }

const Map<String, String> _genderKeys = {
  'Female': 'gender_female',
  'Male': 'gender_male',
  'Other': 'gender_other',
  'Prefer not to say': 'gender_na',
};

class _ReminderDef {
  final String key;
  final int id;
  final String sectionKey;
  final String titleKey;
  final String bodyKey;
  final IconData icon;
  final TimeOfDay defaultTime;

  const _ReminderDef({
    required this.key,
    required this.id,
    required this.sectionKey,
    required this.titleKey,
    required this.bodyKey,
    required this.icon,
    required this.defaultTime,
  });
}

const List<_ReminderDef> _reminderDefs = [
  _ReminderDef(
    key: 'pill',
    id: 101,
    sectionKey: 'rem_sec_med',
    titleKey: 'rem_pill_title',
    bodyKey: 'rem_pill_body',
    icon: Icons.medication_outlined,
    defaultTime: TimeOfDay(hour: 20, minute: 0),
  ),
  _ReminderDef(
    key: 'weight',
    id: 201,
    sectionKey: 'rem_sec_life',
    titleKey: 'rem_weight_title',
    bodyKey: 'rem_weight_body',
    icon: Icons.monitor_weight_outlined,
    defaultTime: TimeOfDay(hour: 7, minute: 0),
  ),
  _ReminderDef(
    key: 'sleep',
    id: 202,
    sectionKey: 'rem_sec_life',
    titleKey: 'rem_sleep_title',
    bodyKey: 'rem_sleep_body',
    icon: Icons.bedtime_outlined,
    defaultTime: TimeOfDay(hour: 22, minute: 0),
  ),
  _ReminderDef(
    key: 'water',
    id: 203,
    sectionKey: 'rem_sec_life',
    titleKey: 'rem_water_title',
    bodyKey: 'rem_water_body',
    icon: Icons.water_drop_outlined,
    defaultTime: TimeOfDay(hour: 10, minute: 0),
  ),
  _ReminderDef(
    key: 'temperature',
    id: 204,
    sectionKey: 'rem_sec_life',
    titleKey: 'rem_temp_title',
    bodyKey: 'rem_temp_body',
    icon: Icons.thermostat_outlined,
    defaultTime: TimeOfDay(hour: 7, minute: 30),
  ),
];

class _ProfileDraft {
  static String? gender;
  static String dob = '';
  static String height = '';
  static String weight = '';
  static bool isMetric = true;
  static void loadFrom(Map<String, dynamic> m) {
    gender = m['gender'] as String?;
    dob = (m['dob'] ?? '') as String;
    height = (m['height'] ?? '') as String;
    weight = (m['weight'] ?? '') as String;
    isMetric = m['isMetric'] as bool? ?? true;
  }

  // Pilihan persetujuan (consent) opsional
  static bool consentAnalytics = false;
  static bool consentPersonalized = false;
  static bool consentMarketing = false;

  static void clear() {
    gender = null;
    dob = '';
    height = '';
    weight = '';
    isMetric = true;
    consentAnalytics = false;
    consentPersonalized = false;
    consentMarketing = false;
  }
}

class ProfileScreen extends StatefulWidget {
  final Map<String, String>? userData;

  const ProfileScreen({Key? key, this.userData}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with WidgetsBindingObserver {
  ProfileSubPage _currentPage = ProfileSubPage.main;
  bool _isLoggedIn = false;

  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _dobController;
  late TextEditingController _heightController;
  late TextEditingController _weightController;
  String? _selectedGender;

  File? _profileImage;
  final ImagePicker _picker = ImagePicker();

  bool _isMetricSystem = true;
  final TextEditingController _helpSearchController = TextEditingController();
  String _helpQuery = '';
  // Reminders
  bool _reminderChecking = true;
  bool _reminderPermission = false;
  final Map<String, bool> _reminderOn = {};
  final Map<String, TimeOfDay> _reminderTime = {};

  static final RegExp _emailRegex = RegExp(r'^[\w\-.]+@([\w\-]+\.)+[\w\-]{2,}$');

  /// Semua nilai 'title', 'q', dan 'a' adalah KEY di app_strings.dart.
  final List<Map<String, dynamic>> _faqs = [
    {
      'title': 'faq_cat_start',
      'icon': Icons.rocket_launch_outlined,
      'faqs': [
        {'q': 'faq_start_1_q', 'a': 'faq_start_1_a'},
        {'q': 'faq_start_2_q', 'a': 'faq_start_2_a'},
        {'q': 'faq_start_3_q', 'a': 'faq_start_3_a'},
        {'q': 'faq_start_4_q', 'a': 'faq_start_4_a'},
      ]
    },
    {
      'title': 'faq_cat_cycle',
      'icon': Icons.water_drop_outlined,
      'faqs': [
        {'q': 'faq_cycle_1_q', 'a': 'faq_cycle_1_a'},
        {'q': 'faq_cycle_2_q', 'a': 'faq_cycle_2_a'},
        {'q': 'faq_cycle_3_q', 'a': 'faq_cycle_3_a'},
        {'q': 'faq_cycle_4_q', 'a': 'faq_cycle_4_a'},
        {'q': 'faq_cycle_5_q', 'a': 'faq_cycle_5_a'},
      ]
    },
    {
      'title': 'faq_cat_acct',
      'icon': Icons.badge_outlined,
      'faqs': [
        {'q': 'faq_acct_1_q', 'a': 'faq_acct_1_a'},
        {'q': 'faq_acct_2_q', 'a': 'faq_acct_2_a'},
        {'q': 'faq_acct_3_q', 'a': 'faq_acct_3_a'},
        {'q': 'faq_acct_4_q', 'a': 'faq_acct_4_a'},
        {'q': 'faq_acct_5_q', 'a': 'faq_acct_5_a'},
      ]
    },
    {
      'title': 'faq_cat_priv',
      'icon': Icons.lock_outline,
      'faqs': [
        {'q': 'faq_priv_1_q', 'a': 'faq_priv_1_a'},
        {'q': 'faq_priv_2_q', 'a': 'faq_priv_2_a'},
        {'q': 'faq_priv_3_q', 'a': 'faq_priv_3_a'},
        {'q': 'faq_priv_4_q', 'a': 'faq_priv_4_a'},
      ]
    },
    {
      'title': 'faq_cat_fix',
      'icon': Icons.build_outlined,
      'faqs': [
        {'q': 'faq_fix_1_q', 'a': 'faq_fix_1_a'},
        {'q': 'faq_fix_2_q', 'a': 'faq_fix_2_a'},
        {'q': 'faq_fix_3_q', 'a': 'faq_fix_3_a'},
        {'q': 'faq_fix_4_q', 'a': 'faq_fix_4_a'},
      ]
    },
  ];

  String get _photoAccount =>
      _isLoggedIn ? (globalUserData?['email'] ?? _emailController.text.trim()) : 'guest';

  void _syncPhoto() {
    if (!mounted) return;
    final p = ProfilePhotoStore.path.value;
    setState(() => _profileImage = p == null ? null : File(p));
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    // Status login: dari parameter, atau dari data global kalau parameter kosong
    _isLoggedIn = widget.userData != null || isUserLoggedIn;
    final name = widget.userData?['name'] ?? globalUserData?['name'] ?? 'Lunary User';
    final email = widget.userData?['email'] ?? globalUserData?['email'] ?? 'user@lunary.com';

    _nameController = TextEditingController(text: name);
    _emailController = TextEditingController(text: email);

    // Data tambahan profil dipulihkan dari memori
    if (isUserLoggedIn && CloudSync.profile != null) {
      _ProfileDraft.loadFrom(CloudSync.profile!);
    }
    _dobController = TextEditingController(text: _ProfileDraft.dob);
    _heightController = TextEditingController(text: _ProfileDraft.height);
    _weightController = TextEditingController(text: _ProfileDraft.weight);
    _selectedGender = _ProfileDraft.gender;
    _isMetricSystem = _ProfileDraft.isMetric;
    final savedPhoto = ProfilePhotoStore.path.value;
    if (savedPhoto != null) _profileImage = File(savedPhoto);
    ProfilePhotoStore.path.addListener(_syncPhoto);
    ProfilePhotoStore.load(_photoAccount);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    ProfilePhotoStore.path.removeListener(_syncPhoto);
    _nameController.dispose();
    _emailController.dispose();
    _dobController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    _helpSearchController.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // Foto profil
  // ---------------------------------------------------------------------------

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        maxWidth: 256,
        maxHeight: 256,
        imageQuality: 70,
      );

      if (pickedFile != null) {
        await ProfilePhotoStore.save(_photoAccount, pickedFile.path);
        if (!mounted) return;
        _showSnackBar(context.trRead('pf_photo_updated'));
      }
    } catch (e) {
      if (!mounted) return;
      _showSnackBar(context.trRead('pf_photo_failed', {'error': '$e'}));
    }
  }

  void _deleteProfilePhoto() {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.trRead('pf_delete_photo_title')),
        content: Text(context.trRead('pf_delete_photo_body')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(context.trRead('cancel')),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () {
              Navigator.pop(dialogContext);
              ProfilePhotoStore.remove(_photoAccount);
              _showSnackBar(context.trRead('pf_photo_removed'));
            },
            child: Text(context.trRead('delete'), style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  /// Belum punya foto  -> opsi "Add profile photo" (kamera / galeri)
  /// Sudah punya foto  -> opsi Edit, Change, Delete
  /// (Di halaman Edit Profile, opsi "Edit" disembunyikan karena sudah di halaman itu.)
  void _showProfilePhotoOptions({bool fromEditPage = false}) {
    if (_profileImage == null) {
      _showOptionsSheet(
        title: context.trRead('pf_add_photo'),
        options: [
          _buildSheetOption(
            icon: Icons.photo_camera_outlined,
            label: context.trRead('pf_take_photo'),
            onTap: () => _pickImage(ImageSource.camera),
          ),
          _buildSheetOption(
            icon: Icons.photo_library_outlined,
            label: context.trRead('pf_choose_gallery'),
            onTap: () => _pickImage(ImageSource.gallery),
          ),
        ],
      );
      return;
    }

    _showOptionsSheet(
      title: context.trRead('pf_photo'),
      options: [
        if (!fromEditPage)
          _buildSheetOption(
            icon: Icons.edit_outlined,
            label: context.trRead('edit'),
            onTap: () => setState(() => _currentPage = ProfileSubPage.editProfile),
          ),
        _buildSheetOption(
          icon: Icons.photo_library_outlined,
          label: context.trRead('change'),
          onTap: _showChangePhotoSourceSheet,
        ),
        _buildSheetOption(
          icon: Icons.delete_outline,
          label: context.trRead('delete'),
          iconColor: Colors.redAccent,
          textColor: Colors.redAccent,
          onTap: _deleteProfilePhoto,
        ),
      ],
    );
  }

  void _showChangePhotoSourceSheet() {
    // Dipanggil setelah sheet sebelumnya ditutup
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _showOptionsSheet(
        title: context.trRead('pf_change_photo'),
        options: [
          _buildSheetOption(
            icon: Icons.photo_camera_outlined,
            label: context.trRead('pf_take_photo'),
            onTap: () => _pickImage(ImageSource.camera),
          ),
          _buildSheetOption(
            icon: Icons.photo_library_outlined,
            label: context.trRead('pf_choose_gallery'),
            onTap: () => _pickImage(ImageSource.gallery),
          ),
        ],
      );
    });
  }

  void _showOptionsSheet({required String title, required List<Widget> options}) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildSheetHandle(),
              const SizedBox(height: 14),
              Text(title,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.darkText)),
              const SizedBox(height: 8),
              ...options,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSheetOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color? iconColor,
    Color textColor = AppColors.darkText,
  }) {
    return ListTile(
      leading: Icon(icon, color: iconColor ?? AppColors.primaryPurple),
      title: Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: textColor)),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
    );
  }

  Widget _buildSheetHandle() {
    return Center(
      child: Container(
        width: 40,
        height: 4,
        decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(4)),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Helper umum
  // ---------------------------------------------------------------------------

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showComingSoon(String feature) => _showSnackBar('$feature is coming soon');

  /// Pindah ke halaman Lunary AI dari Help Center
  void _openLunaryAI() {
    handleAppNavTap(context, AppNavTab.lunaryAi);
  }

  Future<bool> _onWillPop() async {
    if (_currentPage != ProfileSubPage.main) {
      setState(() => _currentPage = ProfileSubPage.main);
      return false;
    }
    return true;
  }

  /// Kelengkapan profil (nama & email dianggap selalu terisi)
  double get _profileCompleteness {
    int filled = 2;
    if (_profileImage != null) filled++;
    if (_dobController.text.trim().isNotEmpty) filled++;
    if (_selectedGender != null) filled++;
    if (_heightController.text.trim().isNotEmpty) filled++;
    if (_weightController.text.trim().isNotEmpty) filled++;
    return filled / 7;
  }

  String _formatNumber(double value) {
    final text = value.toStringAsFixed(1);
    return text.endsWith('.0') ? text.substring(0, text.length - 2) : text;
  }

  /// Ganti sistem satuan + konversi nilai tinggi/berat yang sudah terisi.
  /// Metrik: cm & kg. Imperial: inch & lb.
  void _onMetricChanged(bool useMetric) {
    final h = double.tryParse(_heightController.text.trim().replaceAll(',', '.'));
    final w = double.tryParse(_weightController.text.trim().replaceAll(',', '.'));

    setState(() {
      if (h != null) {
        _heightController.text = _formatNumber(useMetric ? h * 2.54 : h / 2.54);
      }
      if (w != null) {
        _weightController.text = _formatNumber(useMetric ? w / 2.2046226 : w * 2.2046226);
      }
      _isMetricSystem = useMetric;
    });
  }

  // ---------------------------------------------------------------------------
  // Aksi akun
  // ---------------------------------------------------------------------------

  void _saveProfile() {
    final newName = _nameController.text.trim();
    final newEmail = _emailController.text.trim();
    final heightText = _heightController.text.trim().replaceAll(',', '.');
    final weightText = _weightController.text.trim().replaceAll(',', '.');

    if (newName.isEmpty) {
      _showSnackBar(context.trRead('pf_err_name'));
      return;
    }
    if (!newEmail.startsWith('+') && !_emailRegex.hasMatch(newEmail)) {
      _showSnackBar(context.trRead('pf_err_email'));
      return;
    }
    if (heightText.isNotEmpty && (double.tryParse(heightText) ?? 0) <= 0) {
      _showSnackBar(context.trRead('pf_err_height'));
      return;
    }
    if (weightText.isNotEmpty && (double.tryParse(weightText) ?? 0) <= 0) {
      _showSnackBar(context.trRead('pf_err_weight'));
      return;
    }

    // Simpan data tambahan profil
    _ProfileDraft.gender = _selectedGender;
    _ProfileDraft.dob = _dobController.text;
    _ProfileDraft.height = heightText;
    _ProfileDraft.weight = weightText;
    _ProfileDraft.isMetric = _isMetricSystem;

    // Foto profil terikat ke email: pindahkan ke email baru
    // sebelum data global diganti (saat ini _photoAccount masih email lama)
    if (_isLoggedIn) {
      ProfilePhotoStore.move(_photoAccount, newEmail);
      TrackerStore.moveAccount(_photoAccount, newEmail);
    }

    // Sinkronkan ke data global (dibaca Home) dan akun terdaftar (dipakai login)
    globalUserData = {'name': newName, 'email': newEmail};
    if (RegisteredAccount.email != null) {
      RegisteredAccount.email = newEmail;
      RegisteredAccount.name = newName;
    }

    CloudSync.pushProfile({
      'gender': _selectedGender,
      'dob': _dobController.text,
      'height': heightText,
      'weight': weightText,
      'isMetric': _isMetricSystem,
    });
    if (_isLoggedIn) AuthService.instance.updateDisplayName(newName);

    setState(() {
      _nameController.text = newName;
      _emailController.text = newEmail;
      _heightController.text = heightText;
      _weightController.text = weightText;
      _currentPage = ProfileSubPage.main;
    });
    _showSnackBar(context.trRead('pf_updated'));
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.trRead('log_out')),
        content: Text(context.trRead('pf_logout_body')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(context.trRead('cancel')),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryPurple),
            onPressed: () async {
              Navigator.pop(dialogContext);

              await AuthService.instance.signOut();
              CloudSync.clear();
              _ProfileDraft.clear();
              ProfilePhotoStore.clearMemory();
              isUserLoggedIn = false;
              globalUserData = null;

              // Kembali ke data tamu di perangkat ini
              CycleSettings.unload();
              await CycleSettings.loadGuest();
              if (!mounted) return;
              context.read<CycleProvider>().reloadFromSettings();

              // Hapus semua halaman, lalu langsung ke Login
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const LoginGateScreen()),
                    (route) => false,
              );
            },
            child: Text(context.trRead('log_out'), style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  /// Hapus akun Firebase. Return false kalau gagal/dibatalkan.
  Future<bool> _deleteFirebaseAccount() async {
    String? password;
    while (true) {
      try {
        return await AuthService.instance.deleteAccount(
          password: password,
          beforeDelete: CloudSync.deleteMyData,
        );
      } on AuthException catch (e) {
        if (!mounted) return false;
        if (e.needsPassword) {
          password = await _askPasswordDialog();
          if (password == null) return false; // dibatalkan
          continue;
        }
        _showSnackBar(e.message);
        return false;
      }
    }
  }

  Future<String?> _askPasswordDialog() async {
    final controller = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.trRead('pf_confirm_pw')),
        content: TextField(
          controller: controller,
          obscureText: true,
          autofocus: true,
          decoration: InputDecoration(hintText: context.trRead('pf_enter_pw')),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(context.trRead('cancel')),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () => Navigator.pop(dialogContext, controller.text),
            child: Text(context.trRead('confirm'), style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showDeleteAccountDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.trRead('pf_delete_account_title'),
            style: const TextStyle(color: Colors.redAccent)),
        content: Text(context.trRead('pf_delete_account_body')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(context.trRead('cancel')),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () async {
              Navigator.pop(dialogContext);
              final email = _emailController.text.trim();
              final provider = context.read<CycleProvider>();

              // 0. Hapus akun Firebase dulu. Kalau gagal/dibatalkan, data di HP tidak disentuh.
              final firebaseDeleted = await _deleteFirebaseAccount();
              if (!firebaseDeleted || !mounted) return;

              // 1. Hapus data akun ini dulu (setelah ini tidak ada akun aktif)
              await CycleSettings.deleteAccountData();
              await TrackerStore.clearAccount(email);
              await ProfilePhotoStore.remove(email);
              ReminderService.cancelAll();

              // 2. Bersihkan provider (tidak menulis apa pun karena tidak ada akun aktif)
              provider.clearAllData();

              // 3. Hapus akun terdaftar & status login
              RegisteredAccount.clear();
              isUserLoggedIn = false;
              globalUserData = null;
              _ProfileDraft.clear();

              // 4. Aktifkan lagi data tamu di perangkat ini
              await CycleSettings.loadGuest();
              provider.reloadFromSettings();

              if (!mounted) return;

              final messenger = ScaffoldMessenger.of(context);
              final message = context.trRead('pf_account_deleted');

              // Hapus semua halaman, lalu langsung ke Login (sama seperti logout)
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const LoginGateScreen()),
                    (route) => false,
              );

              messenger.showSnackBar(
                SnackBar(
                  content: Text(message),
                  duration: const Duration(seconds: 2),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: Text(context.trRead('delete'), style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Privasi: info & consent
  // ---------------------------------------------------------------------------

  void _showPrivacyInfoSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.8,
        minChildSize: 0.4,
        maxChildSize: 0.95,
        expand: false,
        builder: (sheetContext, scrollController) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: ListView(
            controller: scrollController,
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            children: [
              _buildSheetHandle(),
              const SizedBox(height: 16),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.primaryPurple.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.shield_outlined, color: AppColors.primaryPurple, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(context.trRead('pf_privacy_sheet_title'),
                        style: const TextStyle(
                            fontSize: 17, fontWeight: FontWeight.bold, color: AppColors.darkText)),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                context.trRead('pf_privacy_sheet_intro'),
                style: const TextStyle(fontSize: 13, color: AppColors.darkerSubText, height: 1.5),
              ),
              const SizedBox(height: 20),
              _buildInfoPoint(
                icon: Icons.money_off_csred_outlined,
                title: context.trRead('pf_pp1_t'),
                description: context.trRead('pf_pp1_d'),
              ),
              _buildInfoPoint(
                icon: Icons.phone_android_outlined,
                title: context.trRead('pf_pp2_t'),
                description: context.trRead('pf_pp2_d'),
              ),
              _buildInfoPoint(
                icon: Icons.tune_outlined,
                title: context.trRead('pf_pp3_t'),
                description: context.trRead('pf_pp3_d'),
              ),
              _buildInfoPoint(
                icon: Icons.delete_sweep_outlined,
                title: context.trRead('pf_pp4_t'),
                description: context.trRead('pf_pp4_d'),
              ),
              _buildInfoPoint(
                icon: Icons.notifications_active_outlined,
                title: context.trRead('pf_pp5_t'),
                description: context.trRead('pf_pp5_d'),
              ),
              _buildInfoPoint(
                icon: Icons.visibility_outlined,
                title: context.trRead('pf_pp6_t'),
                description: context.trRead('pf_pp6_d'),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryPurple,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: () => Navigator.pop(sheetContext),
                  child: Text(context.trRead('got_it'),
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoPoint({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primaryPurple, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.darkText)),
                const SizedBox(height: 2),
                Text(description,
                    style: const TextStyle(fontSize: 12.5, color: AppColors.darkerSubText, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showConsentSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.8,
        minChildSize: 0.4,
        maxChildSize: 0.95,
        expand: false,
        builder: (sheetContext, scrollController) => StatefulBuilder(
          builder: (statefulContext, setSheetState) => Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: ListView(
              controller: scrollController,
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              children: [
                _buildSheetHandle(),
                const SizedBox(height: 16),
                Text(context.trRead('pf_consent_title'),
                    style: const TextStyle(
                        fontSize: 17, fontWeight: FontWeight.bold, color: AppColors.darkText)),
                const SizedBox(height: 8),
                Text(
                  context.trRead('pf_consent_intro'),
                  style: const TextStyle(fontSize: 13, color: AppColors.darkerSubText, height: 1.5),
                ),
                const SizedBox(height: 16),
                _buildConsentTile(
                  title: context.trRead('pf_c1_t'),
                  description: context.trRead('pf_c1_d'),
                  value: true,
                  onChanged: null,
                ),
                _buildConsentTile(
                  title: context.trRead('pf_c2_t'),
                  description: context.trRead('pf_c2_d'),
                  value: _ProfileDraft.consentAnalytics,
                  onChanged: (v) {
                    setSheetState(() => _ProfileDraft.consentAnalytics = v);
                  },
                ),
                _buildConsentTile(
                  title: context.trRead('pf_c3_t'),
                  description: context.trRead('pf_c3_d'),
                  value: _ProfileDraft.consentPersonalized,
                  onChanged: (v) {
                    setSheetState(() => _ProfileDraft.consentPersonalized = v);
                  },
                ),
                _buildConsentTile(
                  title: context.trRead('pf_c4_t'),
                  description: context.trRead('pf_c4_d'),
                  value: _ProfileDraft.consentMarketing,
                  onChanged: (v) {
                    setSheetState(() => _ProfileDraft.consentMarketing = v);
                  },
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppColors.primaryPurple),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    onPressed: () {
                      setSheetState(() {
                        _ProfileDraft.consentAnalytics = false;
                        _ProfileDraft.consentPersonalized = false;
                        _ProfileDraft.consentMarketing = false;
                      });
                      _showSnackBar(context.trRead('pf_withdrawn'));
                    },
                    child: Text(context.trRead('pf_withdraw_all'),
                        style: TextStyle(
                            fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primaryPurple)),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryPurple,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    onPressed: () {
                      Navigator.pop(sheetContext);
                      _showSnackBar(context.trRead('pf_consent_saved'));
                    },
                    child: Text(context.trRead('done'),
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildConsentTile({
    required String title,
    required String description,
    required bool value,
    required ValueChanged<bool>? onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: SwitchListTile(
        activeColor: AppColors.primaryPurple,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        title: Text(title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.darkText)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(description,
              style: const TextStyle(fontSize: 12, color: Colors.grey, height: 1.3)),
        ),
        value: value,
        onChanged: onChanged,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    // Supaya layar digambar ulang saat tema berganti
    // (bahasa otomatis lewat context.tr yang memakai watch)
    context.watchTheme();
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: AppColors.backgroundGradient,
          ),
          child: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: _buildCurrentSubPage(),
                  ),
                ),
                if (_currentPage == ProfileSubPage.main)
                  AppBottomNavBar(
                    currentTab: AppNavTab.profile,
                    onTabSelected: (tab) {
                      if (tab == AppNavTab.profile) return;
                      handleAppNavTap(context, tab);
                    },
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentSubPage() {
    switch (_currentPage) {
      case ProfileSubPage.editProfile:
        return _buildEditProfilePage();
      case ProfileSubPage.reminders:
        return _buildRemindersPage();
      case ProfileSubPage.cycleSettings:
        return _buildCycleSettingsPage();
      case ProfileSubPage.privacySettings:
        return _buildPrivacySettingsPage();
      case ProfileSubPage.help:
        return _buildHelpPage();
      case ProfileSubPage.main:
      default:
        return _buildMainProfilePage();
    }
  }

  Widget _buildMainProfilePage() {
    return ListView(
      key: const ValueKey('MainPage'),
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
      children: [
        Row(
          children: [
            const SizedBox(width: 8),
            Text(
              context.tr('nav_profile'),
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.darkText),
            ),
          ],
        ),
        const SizedBox(height: 20),
        _buildProfileHeaderCard(),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(AppColors.cardRadius),
            boxShadow: [
              BoxShadow(color: AppColors.cardShadow, blurRadius: 15, offset: const Offset(0, 5)),
            ],
          ),
          child: Column(
            children: [
              _buildMenuItem(
                icon: Icons.bar_chart_rounded,
                title: context.tr('pf_charts_reports'),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ReportsScreen(
                      accountId: _isLoggedIn ? _emailController.text.trim() : 'guest',
                      isMetric: _ProfileDraft.isMetric,
                    ),
                  ),
                ),
              ),
              _buildMenuItem(
                icon: Icons.water_drop_outlined,
                title: context.tr('pf_cycle_ovulation'),
                onTap: () => setState(() => _currentPage = ProfileSubPage.cycleSettings),
              ),
              _buildMenuItem(
                icon: Icons.category_outlined,
                title: context.tr('pf_cycle_type'),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CycleTypeScreen()),
                ),
              ),
              _buildMenuItem(
                icon: Icons.notifications_outlined,
                title: context.tr('pf_reminders'),
                onTap: _openReminders,
              ),
              _buildMenuItem(
                icon: Icons.settings_outlined,
                title: context.tr('settings_title'),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AppSettingsScreen()),
                ),
              ),
              _buildMenuItem(
                icon: Icons.lock_outline,
                title: context.tr('pf_privacy_settings'),
                onTap: () => setState(() => _currentPage = ProfileSubPage.privacySettings),
              ),
              _buildMenuItem(
                icon: Icons.help_outline,
                title: context.tr('pf_help_center'),
                showDivider: false,
                onTap: () => setState(() => _currentPage = ProfileSubPage.help),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(AppColors.cardRadius),
            boxShadow: [
              BoxShadow(color: AppColors.cardShadow, blurRadius: 15, offset: const Offset(0, 5)),
            ],
          ),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        color: AppColors.primaryPurple.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(12)),
                    child: Icon(Icons.security_rounded, color: AppColors.primaryPurple, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(context.tr('pf_protected_title'),
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.darkText)),
                        const SizedBox(height: 4),
                        Text(context.tr('pf_protected_body'),
                            style: const TextStyle(
                                fontSize: 12, color: AppColors.darkerSubText, height: 1.4)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: AppColors.primaryPurple.withOpacity(0.08),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: _showPrivacyInfoSheet,
                  child: Text(context.tr('pf_learn_more'),
                      style: TextStyle(color: AppColors.primaryPurple, fontWeight: FontWeight.w600, fontSize: 13)),
                ),
              ),
            ],
          ),
        ),
        if (_isLoggedIn) ...[
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryPurple,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              onPressed: _showLogoutDialog,
              child: Text(context.tr('log_out'),
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white)),
            ),
          ),
        ],
        const SizedBox(height: 24),
        const Center(
          child: Column(
            children: [
              Text('Lunary Period & Ovulation Tracker', style: TextStyle(fontSize: 12, color: AppColors.subText)),
              SizedBox(height: 2),
              Text('Version 1.0.0', style: TextStyle(fontSize: 12, color: AppColors.subText)),
              SizedBox(height: 2),
              Text('© 2026 Lunary Health, Inc.', style: TextStyle(fontSize: 12, color: AppColors.subText)),
            ],
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildProfileHeaderCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppColors.cardRadius),
        boxShadow: [
          BoxShadow(color: AppColors.cardShadow, blurRadius: 15, offset: const Offset(0, 5)),
        ],
      ),
      child: _isLoggedIn ? _buildLoggedInProfileContent() : _buildGuestProfileContent(),
    );
  }

  Widget _buildLoggedInProfileContent() {
    final completeness = _profileCompleteness;
    final percent = (completeness * 100).round();

    return Column(
      children: [
        Row(
          children: [
            // Tap foto: belum ada -> tambah foto, sudah ada -> Edit / Change / Delete
            GestureDetector(
              onTap: () => _showProfilePhotoOptions(),
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.avatar,
                      border: Border.all(color: Colors.white, width: 2.5),
                      image: _profileImage != null
                          ? DecorationImage(
                        image: FileImage(_profileImage!),
                        fit: BoxFit.cover,
                      )
                          : null,
                    ),
                    child: _profileImage == null
                        ? const Center(child: Icon(Icons.person_rounded, color: Colors.white, size: 32))
                        : null,
                  ),
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(color: AppColors.primaryPink, shape: BoxShape.circle),
                    child: Icon(_profileImage == null ? Icons.add : Icons.edit, size: 10, color: Colors.white),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_nameController.text,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.darkText)),
                  const SizedBox(height: 2),
                  Text(_emailController.text,
                      style: const TextStyle(fontSize: 13, color: AppColors.darkerSubText)),
                  const SizedBox(height: 6),
                  GestureDetector(
                    onTap: () => setState(() => _currentPage = ProfileSubPage.editProfile),
                    child: Text(context.tr('pf_edit_info'),
                        style: TextStyle(fontSize: 13, color: AppColors.primaryPink, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (completeness < 1) ...[
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: completeness,
                    minHeight: 6,
                    backgroundColor: AppColors.primaryPurple.withOpacity(0.12),
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryPurple),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text('$percent%',
                  style: TextStyle(
                      fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primaryPurple)),
            ],
          ),
          const SizedBox(height: 6),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(context.tr('pf_complete_profile'),
                style: const TextStyle(fontSize: 12, color: AppColors.darkerSubText)),
          ),
        ],
      ],
    );
  }

  Widget _buildGuestProfileContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.avatar,
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Icon(Icons.person_rounded, color: Colors.white, size: 26),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                context.tr('pf_login_title'),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkText,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          context.tr('pf_login_body'),
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.darkerSubText,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          width: double.infinity,
          height: 44,
          child: ElevatedButton(
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );

              if (result != null && result is Map<String, dynamic>) {
                isUserLoggedIn = true;
                globalUserData = {
                  'name': result['name'] ?? 'Lunary User',
                  'email': result['email'] ?? 'user@lunary.com',
                };
                setState(() {
                  _isLoggedIn = true;
                  _nameController.text = globalUserData!['name']!;
                  _emailController.text = globalUserData!['email']!;
                });

                // Survei siklus (sekali per akun)
                final surveyShown = await showSurveyIfNeeded(context, globalUserData!['email']!);
                if (!mounted) return;
                if (surveyShown) {
                  // Setelah survei (diisi / dilewati) langsung ke beranda
                  handleAppNavTap(context, AppNavTab.cycle);
                } else {
                  setState(() {});
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryPurple,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: Text(
              context.tr('pf_login_signup'),
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEditProfilePage() {
    return Column(
      key: const ValueKey('EditProfilePage'),
      children: [
        _buildSubPageHeader(context.tr('pf_edit_profile')),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Center(
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        width: 76,
                        height: 76,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.avatar,
                          image: _profileImage != null
                              ? DecorationImage(
                            image: FileImage(_profileImage!),
                            fit: BoxFit.cover,
                          )
                              : null,
                        ),
                        child: _profileImage == null
                            ? const Icon(Icons.person, size: 46, color: Colors.white)
                            : null,
                      ),
                      GestureDetector(
                        onTap: () => _showProfilePhotoOptions(fromEditPage: true),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(color: AppColors.primaryPurple, shape: BoxShape.circle),
                          child: const Icon(Icons.camera_alt, size: 16, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () => _showProfilePhotoOptions(fromEditPage: true),
                  child: Text(
                      _profileImage == null
                          ? context.tr('pf_add_photo_link')
                          : context.tr('pf_change_picture'),
                      style: TextStyle(
                          color: AppColors.primaryPurple, fontWeight: FontWeight.bold, fontSize: 13)),
                ),
                const SizedBox(height: 20),

                _buildInputField(
                    label: context.tr('pf_full_name'),
                    controller: _nameController,
                    icon: Icons.person_outline),
                const SizedBox(height: 12),
                _buildInputField(
                    label: context.tr('pf_email'),
                    controller: _emailController,
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress),
                const SizedBox(height: 12),
                _buildInputField(
                  label: context.tr('pf_dob'),
                  controller: _dobController,
                  icon: Icons.calendar_today_outlined,
                  hintText: context.tr('pf_dob_hint'),
                  readOnly: true,
                  onTap: () async {
                    final lang = context.read<LocaleController>().code;
                    DateTime? picked = await showDatePicker(
                      context: context,
                      locale: Locale(lang),
                      initialDate: DateTime(2000, 1, 1),
                      firstDate: DateTime(1940),
                      lastDate: DateTime.now(),
                    );
                    if (picked != null && mounted) {
                      setState(() {
                        _dobController.text =
                        "${picked.day} ${context.trRead('month_${picked.month}')} ${picked.year}";
                      });
                    }
                  },
                ),
                const SizedBox(height: 12),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(context.tr('pf_gender'),
                        style: const TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.darkText)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _selectedGender,
                          hint: Text(context.tr('pf_gender_hint'),
                              style: TextStyle(color: Colors.grey.shade400, fontSize: 14)),
                          isExpanded: true,
                          items: _genderKeys.entries.map((e) {
                            return DropdownMenuItem<String>(
                              value: e.key,
                              child: Text(context.tr(e.value)),
                            );
                          }).toList(),
                          onChanged: (newValue) => setState(() => _selectedGender = newValue),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Metric system (dipindah dari App Settings)
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: SwitchListTile(
                    activeColor: AppColors.primaryPurple,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                    title: Text(context.tr('pf_metric'),
                        style: const TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.darkText)),
                    subtitle: Text(
                        context.tr(_isMetricSystem ? 'pf_using_metric' : 'pf_using_imperial'),
                        style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    value: _isMetricSystem,
                    onChanged: _onMetricChanged,
                  ),
                ),
                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: _buildInputField(
                        label: context.tr('pf_height'),
                        controller: _heightController,
                        icon: Icons.height,
                        hintText: context.tr('pf_eg', {'v': _isMetricSystem ? '160' : '63'}),
                        suffixText: _isMetricSystem ? 'cm' : 'in',
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildInputField(
                        label: context.tr('pf_weight'),
                        controller: _weightController,
                        icon: Icons.monitor_weight_outlined,
                        hintText: context.tr('pf_eg', {'v': _isMetricSystem ? '52' : '115'}),
                        suffixText: _isMetricSystem ? 'kg' : 'lb',
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryPurple,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    onPressed: _saveProfile,
                    child: Text(context.tr('pf_save_changes'),
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Reminders
  // ---------------------------------------------------------------------------

  /// Cek ulang izin saat user kembali dari layar pengaturan "Alarms & reminders".
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _currentPage == ProfileSubPage.reminders) {
      _refreshReminders();
    }
  }

  Future<void> _openReminders() async {
    setState(() {
      _currentPage = ProfileSubPage.reminders;
      _reminderChecking = true;
    });
    await _refreshReminders();
  }

  Future<void> _refreshReminders() async {
    final granted = await ReminderService.hasPermission();
    final on = <String, bool>{};
    final times = <String, TimeOfDay>{};
    for (final d in _reminderDefs) {
      on[d.key] = await ReminderService.isEnabled(d.key);
      times[d.key] = await ReminderService.getTime(d.key, d.defaultTime);
    }
    if (!mounted) return;
    setState(() {
      _reminderPermission = granted;
      _reminderOn
        ..clear()
        ..addAll(on);
      _reminderTime
        ..clear()
        ..addAll(times);
      _reminderChecking = false;
    });
  }

  Future<void> _allowReminders() async {
    final result = await ReminderService.requestPermission();
    await _refreshReminders();
    if (!mounted) return;

    if (result == ReminderPermissionResult.notificationsDenied) {
      _showSnackBar(context.trRead('pf_notif_blocked'));
    } else if (result == ReminderPermissionResult.needsAlarmPermission) {
      _showSnackBar(context.trRead('pf_alarm_needed'));
    }
  }

  Future<void> _toggleReminder(_ReminderDef d, bool value) async {
    final time = _reminderTime[d.key] ?? d.defaultTime;
    final title = context.trRead(d.titleKey);
    final body = context.trRead(d.bodyKey);
    try {
      if (value) {
        await ReminderService.enableDaily(
          key: d.key,
          id: d.id,
          title: title,
          body: body,
          time: time,
        );
      } else {
        await ReminderService.disable(key: d.key, id: d.id);
      }
      if (!mounted) return;
      setState(() => _reminderOn[d.key] = value);
      _showSnackBar(value
          ? context.trRead('pf_rem_set', {'title': title, 'time': time.format(context)})
          : context.trRead('pf_rem_off', {'title': title}));
    } catch (e) {
      if (!mounted) return;
      _showSnackBar(context.trRead('pf_rem_fail'));
    }
  }

  Future<void> _pickReminderTime(_ReminderDef d) async {
    final current = _reminderTime[d.key] ?? d.defaultTime;
    final picked = await showTimePicker(context: context, initialTime: current);
    if (picked == null || !mounted) return;

    final title = context.trRead(d.titleKey);
    final body = context.trRead(d.bodyKey);
    try {
      await ReminderService.enableDaily(
        key: d.key,
        id: d.id,
        title: title,
        body: body,
        time: picked,
      );
      if (!mounted) return;
      setState(() {
        _reminderTime[d.key] = picked;
        _reminderOn[d.key] = true;
      });
      _showSnackBar(
          context.trRead('pf_rem_set', {'title': title, 'time': picked.format(context)}));
    } catch (e) {
      if (!mounted) return;
      _showSnackBar(context.trRead('pf_rem_fail'));
    }
  }

  Future<void> _sendTestAlarm() async {
    try {
      await ReminderService.scheduleTest();
      _showSnackBar('Test alarm will ring in 10 seconds.');
    } catch (e) {
      _showSnackBar('Could not set the test alarm.');
    }
  }

  Widget _buildRemindersPage() {
    return Column(
      key: const ValueKey('RemindersPage'),
      children: [
        _buildSubPageHeader(context.tr('pf_reminders')),
        Expanded(
          child: _reminderChecking
              ? Center(child: CircularProgressIndicator(color: AppColors.primaryPurple))
              : !_reminderPermission
              ? _buildReminderPermissionGate()
              : _buildReminderList(),
        ),
      ],
    );
  }

  /// Ditampilkan sebelum user bisa mengatur alarm.
  Widget _buildReminderPermissionGate() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.primaryPurple.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.alarm, color: AppColors.primaryPurple, size: 36),
              ),
              const SizedBox(height: 16),
              Text(context.tr('pf_alarm_title'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 17, fontWeight: FontWeight.bold, color: AppColors.darkText)),
              const SizedBox(height: 10),
              Text(
                context.tr('pf_alarm_body'),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 13, color: AppColors.darkerSubText, height: 1.5),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryPurple,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: _allowReminders,
                  child: Text(context.tr('allow'),
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
              const SizedBox(height: 6),
              TextButton(
                onPressed: () => setState(() => _currentPage = ProfileSubPage.main),
                child: Text(context.tr('not_now'), style: const TextStyle(color: Colors.grey)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReminderList() {
    final sections = <String>[];
    for (final d in _reminderDefs) {
      if (!sections.contains(d.sectionKey)) sections.add(d.sectionKey);
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        for (final s in sections) _buildReminderSection(s),
      ],
    );
  }

  /// [sectionKey] adalah key di app_strings.dart (mis. 'rem_sec_life').
  Widget _buildReminderSection(String sectionKey) {
    final defs = _reminderDefs.where((d) => d.sectionKey == sectionKey).toList();
    final tiles = <Widget>[];
    for (int i = 0; i < defs.length; i++) {
      tiles.add(_buildReminderTile(defs[i]));
      if (i != defs.length - 1) tiles.add(Divider(height: 1, thickness: 0.5, color: Colors.grey.shade200));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(context.tr(sectionKey),
              style: TextStyle(
                  fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.primaryPurple)),
        ),
        _buildCardContainer(tiles),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildReminderTile(_ReminderDef d) {
    final on = _reminderOn[d.key] ?? false;
    final time = _reminderTime[d.key] ?? d.defaultTime;

    return ListTile(
      onTap: () => _pickReminderTime(d),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      leading: Icon(d.icon, color: AppColors.primaryPurple),
      title: Text(context.tr(d.titleKey),
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.darkText)),
      subtitle: Text(on ? time.format(context) : context.tr('off'),
          style: TextStyle(fontSize: 12, color: on ? AppColors.primaryPurple : Colors.grey)),
      trailing: Switch(
        value: on,
        activeColor: AppColors.primaryPurple,
        onChanged: (v) => _toggleReminder(d, v),
      ),
    );
  }

  /// Ubah satu pengaturan siklus, simpan ke akun, dan segarkan kalender/beranda.
  void _updateCycleSetting(VoidCallback update) {
    setState(update);
    CycleSettings.save();
    context.read<CycleProvider>().onSettingsChanged();
  }

  // ---------------------------------------------------------------------------
  // Cycle and ovulation
  // ---------------------------------------------------------------------------

  Widget _buildCycleSettingsPage() {
    return Column(
      key: const ValueKey('CycleSettingsPage'),
      children: [
        _buildSubPageHeader(context.tr('pf_cycle_ovulation')),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Durasi siklus & periode
                    _buildNumberDropdown(
                      label: context.tr('pf_cycle_length'),
                      value: CycleSettings.cycleLength,
                      min: 20,
                      max: 100,
                      onChanged: (v) => _updateCycleSetting(() => CycleSettings.cycleLength = v),
                    ),
                    _buildNumberDropdown(
                      label: context.tr('pf_period_length'),
                      value: CycleSettings.periodLength,
                      min: 1,
                      max: 12,
                      onChanged: (v) => _updateCycleSetting(() => CycleSettings.periodLength = v),
                    ),
                    _buildSettingDescription(context.tr('pf_cycle_len_desc')),
                    _buildSettingDivider(),

                    // Peluang hamil
                    SwitchListTile(
                      activeColor: AppColors.primaryPurple,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                      title: Text(context.tr('pf_pregnancy_chance'),
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.darkText)),
                      value: CycleSettings.showPregnancyChance,
                      onChanged: (v) => _updateCycleSetting(() => CycleSettings.showPregnancyChance = v),
                    ),
                    _buildSettingDescription(context.tr('pf_pregnancy_desc')),
                    _buildSettingDivider(),

                    // Fase luteal
                    _buildNumberDropdown(
                      label: context.tr('pf_luteal'),
                      value: CycleSettings.lutealPhase,
                      min: 8,
                      max: 17,
                      onChanged: (v) => _updateCycleSetting(() => CycleSettings.lutealPhase = v),
                    ),
                    _buildSettingDescription(context.tr('pf_luteal_desc')),
                    _buildSettingDivider(),

                    // Tampilkan hari siklus
                    SwitchListTile(
                      activeColor: AppColors.primaryPurple,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                      title: Text(context.tr('pf_show_cycle_days'),
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.darkText)),
                      value: CycleSettings.showCycleDays,
                      onChanged: (v) => _updateCycleSetting(() => CycleSettings.showCycleDays = v),
                    ),
                    _buildSettingDescription(context.tr('pf_show_cycle_days_desc')),
                    const SizedBox(height: 4),
                    _buildCycleDayPreview(),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNumberDropdown({
    required String label,
    required int? value,
    required int min,
    required int max,
    required ValueChanged<int?> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(label,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.darkText)),
          ),
          SizedBox(
            width: 110,
            child: DropdownButton<int>(
              value: value,
              isExpanded: true,
              menuMaxHeight: 300,
              hint: Text(context.tr('select'),
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
              underline: Container(height: 1, color: Colors.grey.shade300),
              items: List.generate(max - min + 1, (i) {
                final n = min + i;
                return DropdownMenuItem<int>(
                  value: n,
                  child: Text('$n', style: const TextStyle(fontSize: 14, color: AppColors.darkText)),
                );
              }),
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingDescription(String text) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: Text(text, style: const TextStyle(fontSize: 12.5, color: Colors.grey, height: 1.4)),
    );
  }

  Widget _buildSettingDivider() {
    return Divider(height: 1, thickness: 0.5, color: Colors.grey.shade300);
  }

  /// Contoh tampilan hari siklus: hari haid (pink penuh), prediksi haid (pink garis),
  /// masa subur (teal), dan hari ovulasi (teal garis).
  Widget _buildCycleDayPreview() {
    const teal = Color(0xFF26A69A);
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildPreviewDay('3', color: AppColors.primaryPink, filled: true),
          _buildPreviewDay('4', color: AppColors.primaryPink, filled: true),
          _buildPreviewDay('5', color: AppColors.primaryPink, filled: true),
          _buildPreviewDay('6', color: AppColors.primaryPink, outlined: true),
          _buildPreviewDay('7', color: teal),
          _buildPreviewDay('8', color: teal, outlined: true),
          _buildPreviewDay('9', color: teal),
        ],
      ),
    );
  }

  Widget _buildPreviewDay(String text, {required Color color, bool filled = false, bool outlined = false}) {
    return Container(
      width: 38,
      height: 38,
      margin: const EdgeInsets.symmetric(horizontal: 2),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: filled ? color : Colors.transparent,
        border: outlined ? Border.all(color: color, width: 2) : null,
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: filled ? Colors.white : color,
        ),
      ),
    );
  }

  Widget _buildPrivacySettingsPage() {
    return Column(
      key: const ValueKey('PrivacySettingsPage'),
      children: [
        _buildSubPageHeader(context.tr('pf_privacy_title')),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
            children: [
              _buildSectionTitle(context.tr('pf_general')),
              _buildCardContainer([
                _buildListTile(
                  icon: Icons.shield_outlined,
                  title: context.tr('pf_about_privacy'),
                  subtitle: context.tr('pf_about_privacy_sub'),
                  onTap: _showPrivacyInfoSheet,
                ),
              ]),
              const SizedBox(height: 20),
              _buildSectionTitle(context.tr('pf_my_privacy')),
              _buildCardContainer([
                _buildListTile(
                  icon: Icons.admin_panel_settings_outlined,
                  title: context.tr('pf_consent_title'),
                  subtitle: context.tr('pf_manage_consent_sub'),
                  onTap: _showConsentSheet,
                ),
              ]),
              const SizedBox(height: 20),
              _buildSectionTitle(context.tr('pf_always_active')),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(context.tr('pf_security_notif'),
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.darkText)),
                    const SizedBox(height: 6),
                    Text(
                      context.tr('pf_security_notif_body'),
                      style: const TextStyle(fontSize: 12.5, color: Colors.grey, height: 1.4),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 12, 4, 0),
                child: Text(
                  context.tr('pf_security_notif_note'),
                  style: const TextStyle(fontSize: 12, color: Colors.grey, height: 1.4),
                ),
              ),
              // Hapus akun hanya relevan kalau user sudah login
              if (_isLoggedIn) ...[
                const SizedBox(height: 20),
                _buildCardContainer([
                  _buildListTile(
                    icon: Icons.delete_outline,
                    iconColor: Colors.redAccent,
                    title: context.tr('pf_delete_my_account'),
                    titleColor: Colors.redAccent,
                    subtitle: context.tr('pf_delete_my_account_sub'),
                    onTap: _showDeleteAccountDialog,
                  ),
                ]),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHelpPage() {
    final query = _helpQuery.trim().toLowerCase();

    // Filter FAQ berdasarkan kata kunci di pertanyaan atau jawaban (teks terjemahan)
    final List<Map<String, dynamic>> visibleCategories = [];
    for (final category in _faqs) {
      final matches = (category['faqs'] as List).where((faq) {
        if (query.isEmpty) return true;
        return context.tr(faq['q'].toString()).toLowerCase().contains(query) ||
            context.tr(faq['a'].toString()).toLowerCase().contains(query);
      }).toList();
      if (matches.isNotEmpty) {
        visibleCategories.add({
          'title': category['title'],
          'icon': category['icon'],
          'faqs': matches,
        });
      }
    }

    return Column(
      key: const ValueKey('HelpPage'),
      children: [
        _buildSubPageHeader(context.tr('pf_help_center')),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.softTint,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Text(context.tr('pf_how_help'),
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.darkText)),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _helpSearchController,
                      onChanged: (value) => setState(() => _helpQuery = value),
                      decoration: InputDecoration(
                        hintText: context.tr('pf_search_help'),
                        prefixIcon: Icon(Icons.search, color: AppColors.primaryPurple),
                        suffixIcon: _helpQuery.isNotEmpty
                            ? IconButton(
                          icon: const Icon(Icons.close, size: 18),
                          onPressed: () {
                            _helpSearchController.clear();
                            setState(() => _helpQuery = '');
                          },
                        )
                            : null,
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                        contentPadding: const EdgeInsets.symmetric(vertical: 10),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              if (visibleCategories.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Column(
                    children: [
                      Text(context.tr('pf_no_topics'),
                          style: const TextStyle(fontSize: 13, color: AppColors.darkerSubText)),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: _openLunaryAI,
                        child: Text(context.tr('pf_ask_ai_instead'),
                            style: TextStyle(
                                color: AppColors.primaryPurple, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ),
              ...visibleCategories.map((category) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 4, bottom: 8, top: 8),
                      child: Row(
                        children: [
                          Icon(category['icon'] as IconData, size: 18, color: AppColors.primaryPurple),
                          const SizedBox(width: 8),
                          Text(context.tr(category['title'].toString()),
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.darkText)),
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Column(
                        children: (category['faqs'] as List).map<Widget>((faq) {
                          return ExpansionTile(
                            title: Text(context.tr(faq['q'].toString()),
                                style: const TextStyle(
                                    fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.darkText)),
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 16, right: 16, bottom: 12),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(context.tr(faq['a'].toString()),
                                      style: const TextStyle(
                                          fontSize: 12, color: AppColors.darkerSubText, height: 1.4)),
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                );
              }).toList(),
              const SizedBox(height: 4),
              // Arahkan user ke Lunary AI
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.primaryPurple.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(Icons.auto_awesome,
                              color: AppColors.primaryPurple, size: 22),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(context.tr('pf_still_help'),
                                  style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.darkText)),
                              const SizedBox(height: 2),
                              Text(
                                context.tr('pf_still_help_body'),
                                style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.darkerSubText,
                                    height: 1.3),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryPurple,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: _openLunaryAI,
                        icon: const Icon(Icons.auto_awesome,
                            size: 18, color: Colors.white),
                        label: Text(context.tr('pf_ask_ai'),
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSubPageHeader(String title) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFEEEEEE), width: 1)),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.darkText, size: 22),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
            onPressed: () => setState(() => _currentPage = ProfileSubPage.main),
          ),
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.darkText),
            ),
          ),
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    bool showDivider = true,
    required VoidCallback onTap,
  }) {
    return Column(
      children: [
        ListTile(
          onTap: onTap,
          leading: Icon(icon, color: AppColors.primaryPurple, size: 22),
          title: Text(title,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.darkText)),
          trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.subText, size: 20),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
        ),
        if (showDivider)
          Divider(height: 1, thickness: 0.5, indent: 54, endIndent: 16, color: Colors.grey.withOpacity(0.15)),
      ],
    );
  }

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    String? hintText,
    String? suffixText,
    bool readOnly = false,
    VoidCallback? onTap,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.darkText)),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          readOnly: readOnly,
          onTap: onTap,
          keyboardType: keyboardType,
          style: const TextStyle(fontSize: 14, color: AppColors.darkText),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
            suffixText: suffixText,
            suffixStyle: const TextStyle(fontSize: 13, color: AppColors.darkerSubText),
            filled: true,
            fillColor: Colors.white,
            prefixIcon: Icon(icon, color: AppColors.primaryPurple),
            contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.primaryPurple, width: 2)),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.grey)),
    );
  }

  Widget _buildCardContainer(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(children: children),
    );
  }

  Widget _buildListTile({
    required IconData icon,
    Color? iconColor,
    required String title,
    Color titleColor = AppColors.darkText,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Icon(icon, color: iconColor ?? AppColors.primaryPurple, size: 24),
      title: Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: titleColor)),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4.0),
        child: Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey, height: 1.3)),
      ),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
    );
  }
}