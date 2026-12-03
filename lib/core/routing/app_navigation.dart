import 'package:provider/provider.dart';
import '../providers/cycle_provider.dart';
import 'package:flutter/material.dart';
import 'package:lunary/features/onboarding/screens/onboarding_screen.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/calendar/screens/calendar_screen.dart';
import '../../features/insights/screens/insights_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/profile/screens/login_screen.dart';
import '../../features/lunary_ai/screens/lunary_ai_screen.dart';
import '../services/cycle_settings.dart';
import '../services/cloud_sync.dart';
import '../services/profile_photo_store.dart';
import '../services/tracker_store.dart';

enum AppNavTab {
  cycle,
  calendar,
  lunaryAi,
  insights,
  profile,
}

// Global auth status
bool isUserLoggedIn = false;
Map<String, String>? globalUserData;

void handleAppNavTap(BuildContext context, AppNavTab tab) {
  switch (tab) {
    case AppNavTab.cycle:
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
      break;

    case AppNavTab.calendar:
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const CalendarScreen()),
      );
      break;

    case AppNavTab.insights:
      checkAuthAndExecute(context, onSuccess: () {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const InsightsScreen()),
        );
      });
      break;

    case AppNavTab.profile:
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ProfileScreen(userData: globalUserData),
        ),
      );
      break;

    case AppNavTab.lunaryAi:
      checkAuthAndExecute(context, onSuccess: () {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const LunaryAiScreen()),
        );
      });
      break;
  }
}

// Feature protection helper
void checkAuthAndExecute(BuildContext context, {required VoidCallback onSuccess}) {
  if (isUserLoggedIn) {
    onSuccess();
  } else {
    showLoginRequiredDialog(context);
  }
}

/// Dipakai setelah login/register dari Profile atau dialog "Limited Access".
/// Memuat data akun, dan kalau akun ini belum pernah survei, membuka
/// Onboarding -> Survei, lalu kembali ke pemanggil.
/// Return true kalau onboarding/survei baru saja ditampilkan.
Future<bool> showSurveyIfNeeded(BuildContext context, String email) async {
  final needsOnboarding = await prepareAccountAfterLogin(context, email);
  if (!needsOnboarding || !context.mounted) return false;

  // Onboarding -> Survei, lalu kembali ke pemanggil
  await Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => OnboardingFlowScreen(
        name: globalUserData?['name'] ?? '',
        email: email,
        returnToCaller: true,
      ),
    ),
  );
  return true;
}

/// Dipakai setelah login/register.
/// Memuat data akun (cloud + lokal), lalu mengembalikan true kalau
/// akun ini belum pernah menyelesaikan survei (artinya perlu tampil onboarding + survei).
Future<bool> prepareAccountAfterLogin(BuildContext context, String email) async {
  // 1. Data di cloud menang
  final pull = await CloudSync.pullAll(email);
  if (pull == CloudPull.applied) {
    await OnboardingStore.restoreFromCloud(email);
  }

  // 2. Belum ada data di cloud: pindahkan data tamu (kalau ada)
  if (pull == CloudPull.none) {
    final adopted = await CycleSettings.adoptGuestDataInto(email);
    if (adopted) {
      await TrackerStore.adoptGuestData(email);
    }
  }

  await CycleSettings.loadFor(email);
  await ProfilePhotoStore.restoreFromCloud(email);
  await ProfilePhotoStore.load(email);
  if (!context.mounted) return false;
  context.read<CycleProvider>().reloadFromSettings();

  // 3. Akun baru di cloud: unggah data lokal
  if (pull == CloudPull.none) {
    await CloudSync.pushAll(email);
  }

  // 4. Perlu survei kalau akun ini belum pernah menyelesaikannya
  final done = await CycleSettings.isSurveyDone(email);
  return !done;
}

// Login / Register prompt pop-up
void showLoginRequiredDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (dialogContext) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Text(
        'Limited Access',
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
      ),
      content: const Text(
        'This feature requires an account so your health data can be safely stored in the cloud.',
        style: TextStyle(fontSize: 13, height: 1.4),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: const Text('Maybe Later', style: TextStyle(color: Colors.grey)),
        ),
        ElevatedButton(
          onPressed: () async {
            Navigator.pop(dialogContext); // Close the dialog first

            // Open LoginScreen and wait for the login result
            final result = await Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const LoginScreen()),
            );

            // If the user logged in successfully
            if (result != null && result is Map<String, dynamic>) {
              isUserLoggedIn = true;
              globalUserData = {
                'name': result['name'] ?? 'Lunary User',
                'email': result['email'] ?? 'user@lunary.com',
              };

              if (!context.mounted) return;

              try {
                // Onboarding + survei (sekali per akun)
                final surveyShown =
                await showSurveyIfNeeded(context, globalUserData!['email']!);
                if (!context.mounted) return;

                if (surveyShown) {
                  // Setelah onboarding + survei langsung ke beranda
                  handleAppNavTap(context, AppNavTab.cycle);
                } else {
                  // Open the Profile page to show the latest login status
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ProfileScreen(userData: globalUserData),
                    ),
                  );
                }
              } catch (e) {
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Failed to prepare account: $e')),
                );
              }
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF7C3AED),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 0,
          ),
          child: const Text(
            'Login / Register',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    ),
  );
}

/// Layar perantara setelah logout: langsung membuka Login, lalu
/// akun baru -> Onboarding -> Survei -> Home, login akun lama -> Home.
/// Kalau user menekan back di Login, Login dibuka lagi.
class LoginGateScreen extends StatefulWidget {
  const LoginGateScreen({super.key});

  @override
  State<LoginGateScreen> createState() => _LoginGateScreenState();
}

class _LoginGateScreenState extends State<LoginGateScreen> {
  bool _processing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _run());
  }

  Future<void> _run() async {
    // 1. Buka Login sampai user benar-benar berhasil masuk
    dynamic result;
    while (result is! Map) {
      if (!mounted) return;
      result = await Navigator.of(context).push<dynamic>(
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
    if (!mounted) return;

    setState(() => _processing = true);

    final name = (result['name'] ?? 'Lunary User').toString();
    final email = (result['email'] ?? '').toString();

    isUserLoggedIn = true;
    globalUserData = {'name': name, 'email': email};

    try {
      // 2. Muat data akun, lalu cek perlu onboarding + survei atau tidak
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
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const HomeScreen()),
        );
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _processing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load account: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEEBFF),
      body: Center(
        child: _processing
            ? const CircularProgressIndicator(color: Color(0xFF7C3AED))
            : const SizedBox.shrink(),
      ),
    );
  }
}