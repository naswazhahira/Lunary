import 'package:flutter/material.dart';
import 'social_login_row.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/widgets/language_toggle.dart';
import 'phone_login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  // Pesan error disimpan sebagai KEY (diterjemahkan saat dirender) atau
  // teks mentah dari AuthService.
  String? _errorKey;
  String? _errorRaw;
  bool _loading = false;

  static const Color _bgStart = Color(0xFFEEEBFF);
  static const Color _bgEnd = Color(0xFFF6D8E8);

  static const Color _primaryPurple = Color(0xFF7C3AED);
  static const Color _primaryGradientStart = Color(0xFF8B5CF6);
  static const Color _primaryGradientEnd = Color(0xFF6D28D9);
  static const Color _textDark = Color(0xFF2D1B69);
  static const Color _textSubtle = Color(0xFF6B7280);

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _setErrorKey(String key) => setState(() {
    _errorKey = key;
    _errorRaw = null;
  });

  void _setErrorRaw(String message) => setState(() {
    _errorKey = null;
    _errorRaw = message;
  });

  void _clearError() {
    if (_errorKey != null || _errorRaw != null) {
      setState(() {
        _errorKey = null;
        _errorRaw = null;
      });
    }
  }

  Future<void> _handleRegister() async {
    if (_loading) return;

    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final pass = _passwordController.text;
    final confirmPass = _confirmPasswordController.text;

    if (name.isEmpty || email.isEmpty || pass.isEmpty || confirmPass.isEmpty) {
      _setErrorKey('au_err_fill');
      return;
    }

    if (name.length < 3) {
      _setErrorKey('au_err_name_len');
      return;
    }

    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      _setErrorKey('au_err_email_fmt');
      return;
    }

    if (pass.length < 6) {
      _setErrorKey('au_err_pw_len');
      return;
    }

    if (pass != confirmPass) {
      _setErrorKey('au_err_pw_match');
      return;
    }

    setState(() {
      _loading = true;
      _errorKey = null;
      _errorRaw = null;
    });

    try {
      final user = await AuthService.instance.registerWithEmail(name, email, pass);
      if (!mounted) return;

      // Tanpa 'password' -> LoginScreen menganggap ini langsung login
      Navigator.pop(context, Map<String, dynamic>.from(user));
    } on AuthException catch (e) {
      if (!mounted) return;
      _setErrorRaw(e.message);
    } catch (e) {
      if (!mounted) return;
      _setErrorRaw('Sign up failed: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _handleGoogle() async {
    if (_loading) return;
    setState(() {
      _loading = true;
      _errorKey = null;
      _errorRaw = null;
    });

    try {
      final user = await AuthService.instance.signInWithGoogle();
      if (!mounted) return;
      if (user != null) Navigator.pop(context, Map<String, dynamic>.from(user));
    } on AuthException catch (e) {
      if (!mounted) return;
      _setErrorRaw(e.message);
    } catch (e) {
      if (!mounted) return;
      _setErrorRaw('Google sign-in failed: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _handlePhone() async {
    final user = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(builder: (_) => const PhoneLoginScreen()),
    );
    if (user != null && mounted) Navigator.pop(context, user);
  }

  @override
  Widget build(BuildContext context) {
    final errorText = _errorKey != null ? context.tr(_errorKey!) : _errorRaw;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [_bgStart, _bgEnd],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: LanguageToggle(),
                ),
              ),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF6B46C1).withOpacity(0.08),
                            blurRadius: 24,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 76,
                            height: 76,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Color(0xFFA78BFA),
                                  Color(0xFF7C3AED),
                                  Color(0xFF6D28D9),
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF7C3AED).withOpacity(0.3),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.person,
                              size: 44,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            context.tr('au_signup'),
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: _textDark,
                              letterSpacing: -0.5,
                            ),
                          ),
                          const SizedBox(height: 24),
                          _buildInputGroup(
                            label: context.tr('au_name'),
                            child: _buildTextField(
                              controller: _nameController,
                              hintText: context.tr('au_name_hint'),
                              icon: Icons.person_outline,
                              onChanged: (_) => _clearError(),
                            ),
                          ),
                          const SizedBox(height: 16),
                          _buildInputGroup(
                            label: context.tr('au_email'),
                            child: _buildTextField(
                              controller: _emailController,
                              hintText: context.tr('au_email_hint'),
                              icon: Icons.email_outlined,
                              keyboardType: TextInputType.emailAddress,
                              onChanged: (_) => _clearError(),
                            ),
                          ),
                          const SizedBox(height: 16),
                          _buildInputGroup(
                            label: context.tr('au_password'),
                            child: _buildTextField(
                              controller: _passwordController,
                              hintText: context.tr('au_create_pw_hint'),
                              icon: Icons.lock_outline,
                              isPassword: true,
                              onChanged: (_) => _clearError(),
                            ),
                          ),
                          const SizedBox(height: 16),
                          _buildInputGroup(
                            label: context.tr('au_confirm_pw'),
                            child: _buildTextField(
                              controller: _confirmPasswordController,
                              hintText: context.tr('au_confirm_pw_hint'),
                              icon: Icons.lock_reset_outlined,
                              isPassword: true,
                              onChanged: (_) => _clearError(),
                            ),
                          ),
                          if (errorText != null) ...[
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                const Icon(Icons.error_outline_rounded,
                                    color: Colors.redAccent, size: 16),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    errorText,
                                    style: const TextStyle(
                                        color: Colors.redAccent,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ],
                            ),
                          ],
                          const SizedBox(height: 24),
                          Container(
                            width: double.infinity,
                            height: 48,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                              gradient: const LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                colors: [_primaryGradientStart, _primaryGradientEnd],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF6D28D9).withOpacity(0.3),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(24),
                                ),
                              ),
                              onPressed: _loading ? null : _handleRegister,
                              child: _loading
                                  ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2, color: Colors.white),
                              )
                                  : Text(
                                context.tr('au_signup'),
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              const Expanded(
                                  child: Divider(color: Color(0xFFE5E7EB), thickness: 1)),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10),
                                child: Text(
                                  context.tr('au_or_continue'),
                                  style: const TextStyle(
                                      fontSize: 11, color: Color(0xFF9CA3AF)),
                                ),
                              ),
                              const Expanded(
                                  child: Divider(color: Color(0xFFE5E7EB), thickness: 1)),
                            ],
                          ),
                          const SizedBox(height: 18),
                          SocialLoginRow(
                            size: 44,
                            onGoogleTap: _handleGoogle,
                            onPhoneTap: _handlePhone,
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '${context.tr('au_have_account')} ',
                                style: const TextStyle(fontSize: 12, color: _textSubtle),
                              ),
                              GestureDetector(
                                onTap: () => Navigator.pop(context),
                                child: Row(
                                  children: [
                                    Text(
                                      context.tr('au_login_btn'),
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: _primaryPurple,
                                      ),
                                    ),
                                    const SizedBox(width: 2),
                                    const Icon(Icons.arrow_forward_ios_rounded,
                                        size: 10, color: _primaryPurple),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputGroup({required String label, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
              fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF4B5563)),
        ),
        const SizedBox(height: 6),
        child,
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool isPassword = false,
    ValueChanged<String>? onChanged,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFAFAFC),
        borderRadius: BorderRadius.circular(16),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        keyboardType: keyboardType,
        onChanged: onChanged,
        style: const TextStyle(fontSize: 13, color: Color(0xFF1F2937)),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 13),
          prefixIcon: Icon(icon, color: _primaryPurple, size: 20),
          contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFEEEBFF)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFEEEBFF)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: _primaryPurple, width: 1.5),
          ),
        ),
      ),
    );
  }
}