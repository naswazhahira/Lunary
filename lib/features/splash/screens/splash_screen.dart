import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/routing/app_navigation.dart';
import 'package:lunary/features/home/screens/home_screen.dart';
import '../../../core/services/cycle_settings.dart';
import 'package:provider/provider.dart';
import '../../../core/providers/cycle_provider.dart';
import 'package:lunary/features/onboarding/screens/onboarding_screen.dart';
import '../../profile/screens/login_screen.dart';
import '../widgets/crescent_mark_painter.dart';
import '../widgets/cycle_ring_painter.dart';
import '../../../core/services/cloud_sync.dart';
import '../../../core/services/profile_photo_store.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  // design system colors
  static const Color primaryColor = Color(0xFF6C5CE7);     // Ungu Utama
  static const Color secondaryColor = Color(0xFFC7B8ED);   // Ungu Muda
  static const Color accentPinkColor = Color(0xFFE17DA0);  // Pink / Rose
  static const Color darkTextColor = Color(0xFF2E2A4A);    // Dark Text
  static const Color whiteColor = Colors.white;            // Putih

  late AnimationController _controller;
  Timer? _navTimer;

  // animasi
  late Animation<double> _dotsRotation;
  late Animation<double> _dotsRadius;
  late Animation<double> _dotsOpacity;

  late Animation<double> _crescentScale;
  late Animation<double> _crescentOpacity;

  late Animation<double> _textOpacity;

  // color transition animations
  late Animation<Color?> _backgroundColorAnimation;
  late Animation<Color?> _titleTextColorAnimation;
  late Animation<Color?> _subtitleTextColorAnimation;
  late Animation<double> _logoWhiteTransition;

  @override
  void initState() {
    super.initState();

    // durasi
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 5200),
    );

    // 1. titik titik mutar (0% - 25% durasi)
    _dotsRotation = Tween<double>(begin: 0, end: math.pi).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.25, curve: Curves.easeInOutCubic),
      ),
    );

    _dotsRadius = Tween<double>(begin: 1.0, end: 0.1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.15, 0.25, curve: Curves.easeInBack),
      ),
    );

    _dotsOpacity = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.20, 0.25, curve: Curves.easeOut),
      ),
    );

    // 2. muncul bulan gradasi (22% - 38% durasi)
    _crescentScale = Tween<double>(begin: 0.1, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.22, 0.38, curve: Curves.easeOutBack),
      ),
    );

    _crescentOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.22, 0.32, curve: Curves.easeIn),
      ),
    );

    // 3. transisi warna ke ungu, bulan jd putih (65% - 82% durasi)
    _backgroundColorAnimation = ColorTween(
      begin: const Color(0xFFF7F3EE),
      end: primaryColor,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.65, 0.82, curve: Curves.easeInOut),
      ),
    );

    _titleTextColorAnimation = ColorTween(
      begin: primaryColor,
      end: whiteColor,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.65, 0.82, curve: Curves.easeInOut),
      ),
    );

    _subtitleTextColorAnimation = ColorTween(
      begin: Colors.black45,
      end: secondaryColor,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.65, 0.82, curve: Curves.easeInOut),
      ),
    );

    _logoWhiteTransition = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.67, 0.84, curve: Curves.easeInOut),
      ),
    );

    // 4. teks bawah bulan (80% - 95% durasi)
    _textOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.80, 0.95, curve: Curves.easeIn),
      ),
    );

    _controller.forward();

    // Setelah animasi selesai: Home (kalau sesi login tersimpan) atau Login
    _navTimer = Timer(const Duration(milliseconds: 5500), _goNext);
  }

  Future<void> _goNext() async {
    // 1. Sudah pernah login? Pulihkan sesi dan langsung ke Home (tanpa survei)
    final saved = await AuthService.instance.restoreSession();
    if (saved != null && (saved['email'] ?? '').isNotEmpty) {
      isUserLoggedIn = true;
      globalUserData = saved;

      final email = saved['email']!;
      final pull = await CloudSync.pullAll(email);
      if (pull == CloudPull.applied) {
        await OnboardingStore.restoreFromCloud(email);
        await ProfilePhotoStore.restoreFromCloud(email);
      }
      await ProfilePhotoStore.load(email);
      await CycleSettings.loadFor(email);
      if (!mounted) return;

      context.read<CycleProvider>().reloadFromSettings();
      if (pull == CloudPull.none) {
        await CloudSync.pushAll(email); // akun lama: unggah data yang sudah ada di HP
      }
      if (!mounted) return;

      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
      return;
    }

    // 2. Belum login: buka halaman Login
    if (!mounted) return;
    final result = await Navigator.of(context).push<dynamic>(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
    if (!mounted) return;
    if (result == null || result is! Map) return; // user menekan back

    final name = (result['name'] ?? 'Lunary User').toString();
    final email = (result['email'] ?? '').toString();

    isUserLoggedIn = true;
    globalUserData = {'name': name, 'email': email};

    if (email.isNotEmpty) {
      await ProfilePhotoStore.load(email);
    }

    // 3. Muat data akun, lalu cek perlu onboarding + survei atau tidak
    final needsSurvey =
    email.isEmpty ? false : await prepareAccountAfterLogin(context, email);
    if (!mounted) return;

    if (needsSurvey) {
      // Akun baru: Onboarding -> Survei -> Home
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => OnboardingFlowScreen(name: name, email: email),
        ),
      );
    } else {
      // Login akun lama: langsung Home
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    }
  }

  @override
  void dispose() {
    _navTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _controller.reset();
        _controller.forward();
      },
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Scaffold(
            backgroundColor: _backgroundColorAnimation.value,
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // animasi logo
                  SizedBox(
                    width: 140,
                    height: 140,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // layer 1, untuk titik titik
                        if (_dotsOpacity.value > 0)
                          Opacity(
                            opacity: _dotsOpacity.value,
                            child: Transform.rotate(
                              angle: _dotsRotation.value,
                              child: CustomPaint(
                                size: const Size(120, 120),
                                painter: CycleRingPainter(
                                  shrinkFactor: _dotsRadius.value,
                                  primaryColor: primaryColor,
                                  secondaryColor: secondaryColor,
                                  accentPinkColor: accentPinkColor,
                                  darkTextColor: darkTextColor,
                                ),
                              ),
                            ),
                          ),

                        // layer 2, transisi ke putih
                        if (_crescentOpacity.value > 0)
                          Opacity(
                            opacity: _crescentOpacity.value,
                            child: Transform.scale(
                              scale: _crescentScale.value,
                              child: CustomPaint(
                                size: const Size(90, 90),
                                painter: CrescentMarkPainter(
                                  primaryColor: primaryColor,
                                  secondaryColor: secondaryColor,
                                  accentPinkColor: accentPinkColor,
                                  whiteProgress: _logoWhiteTransition.value,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  // layer 3, wordmark
                  Opacity(
                    opacity: _textOpacity.value,
                    child: Column(
                      children: [
                        Text(
                          'lunary',
                          style: TextStyle(
                            fontSize: 44,
                            fontWeight: FontWeight.w600,
                            color: _titleTextColorAnimation.value,
                            letterSpacing: -1.2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'period and cycle tracker',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: _subtitleTextColorAnimation.value,
                            letterSpacing: 0.1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}