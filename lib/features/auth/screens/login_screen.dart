import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/kerjain_button.dart';
import '../../../shared/widgets/kerjain_input.dart';
import '../providers/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  String? _emailError;
  String? _passwordError;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() async {
    setState(() {
      _emailError = Validators.email(_emailController.text);
      _passwordError = Validators.required(_passwordController.text, 'Password');
    });

    if (_emailError == null && _passwordError == null) {
      final success = await context.read<AuthProvider>().login(
            _emailController.text,
            _passwordController.text,
          );
      
      if (success && mounted) {
        context.go('/home');
      } else if (mounted) {
        final error = context.read<AuthProvider>().errorMessage;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(error ?? 'Login gagal', style: const TextStyle(color: AppColors.white)),
            backgroundColor: AppColors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<AuthProvider>().isLoading;

    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height - MediaQuery.of(context).padding.top - MediaQuery.of(context).padding.bottom,
            ),
            child: IntrinsicHeight(
              child: Column(
                children: [
                  // TOP SECTION
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 24),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'KERJA',
                                style: AppTextStyles.displayLarge.copyWith(fontSize: 24),
                              ),
                              TextSpan(
                                text: '//',
                                style: AppTextStyles.displayLarge.copyWith(
                                  fontSize: 24,
                                  color: AppColors.red,
                                ),
                              ),
                              TextSpan(
                                text: 'IN',
                                style: AppTextStyles.displayLarge.copyWith(fontSize: 24),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 40),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'Selamat\nDatang\n',
                                style: AppTextStyles.displayLarge.copyWith(fontSize: 40),
                              ),
                              WidgetSpan(
                                child: Stack(
                                  children: [
                                    Text(
                                      'Kembali.',
                                      style: AppTextStyles.displayLarge.copyWith(fontSize: 40),
                                    ),
                                    Positioned(
                                      bottom: 4,
                                      left: 0,
                                      right: 0,
                                      child: Container(
                                        height: 3,
                                        color: AppColors.red,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Masuk untuk lanjutkan.',
                          style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textGray),
                        ),
                      ],
                    ),
                  ),
                  
                  // BOTTOM SECTION
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: AppColors.dark,
                        borderRadius: BorderRadius.zero,
                      ),
                      padding: const EdgeInsets.all(28),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Masuk ke KerjaIn',
                            style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textGray),
                          ),
                          const SizedBox(height: 24),
                          KerjainInput(
                            label: 'Email',
                            hint: 'Masukkan email anda',
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            errorText: _emailError,
                            onChanged: (val) {
                              if (_emailError != null) setState(() => _emailError = null);
                            },
                          ),
                          const SizedBox(height: 16),
                          KerjainInput(
                            label: 'Password',
                            hint: 'Masukkan password anda',
                            controller: _passwordController,
                            obscureText: _obscurePassword,
                            errorText: _passwordError,
                            onChanged: (val) {
                              if (_passwordError != null) setState(() => _passwordError = null);
                            },
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword ? LucideIcons.eyeOff : LucideIcons.eye,
                                color: AppColors.textGray,
                                size: 20,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  // Forgot password
                                },
                                child: Text(
                                  'Lupa Password?',
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    color: AppColors.red,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 28),
                          KerjainButton(
                            label: 'Masuk',
                            onPressed: _handleLogin,
                            isLoading: isLoading,
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              const Expanded(child: Divider(color: AppColors.lightGray)),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                child: Text(
                                  'atau',
                                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textGray),
                                ),
                              ),
                              const Expanded(child: Divider(color: AppColors.lightGray)),
                            ],
                          ),
                          const SizedBox(height: 20),
                          OutlinedButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Coming soon')),
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(double.infinity, 52),
                              backgroundColor: AppColors.midGray,
                              side: const BorderSide(color: AppColors.lightGray),
                              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text('G', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 18)),
                                const SizedBox(width: 8),
                                Text(
                                  'Lanjutkan dengan Google',
                                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.white),
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Belum punya akun? ',
                                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textGray),
                              ),
                              GestureDetector(
                                onTap: () => context.go('/register'),
                                child: Container(
                                  decoration: const BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(color: AppColors.red, width: 1),
                                    ),
                                  ),
                                  child: Text(
                                    'Daftar',
                                    style: AppTextStyles.bodyMedium.copyWith(
                                      color: AppColors.red,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
