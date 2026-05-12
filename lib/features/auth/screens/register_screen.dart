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

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _acceptedTerms = false;
  String _selectedRole = 'client'; // 'client' or 'freelancer'

  String? _nameError;
  String? _emailError;
  String? _passwordError;
  String? _confirmPasswordError;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleRegister() async {
    setState(() {
      _nameError = Validators.required(_nameController.text, 'Nama Lengkap');
      _emailError = Validators.email(_emailController.text);
      _passwordError = Validators.password(_passwordController.text);
      
      if (_confirmPasswordController.text != _passwordController.text) {
        _confirmPasswordError = 'Password tidak sama';
      } else {
        _confirmPasswordError = null;
      }
    });

    if (_nameError == null && 
        _emailError == null && 
        _passwordError == null && 
        _confirmPasswordError == null) {
      
      if (!_acceptedTerms) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Anda harus menyetujui Syarat & Ketentuan', style: TextStyle(color: AppColors.white)),
            backgroundColor: AppColors.red,
          ),
        );
        return;
      }

      final success = await context.read<AuthProvider>().register(
            _nameController.text,
            _emailController.text,
            _passwordController.text,
            _selectedRole,
          );
      
      if (success && mounted) {
        context.go('/home');
      } else if (mounted) {
        final error = context.read<AuthProvider>().errorMessage;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(error ?? 'Registrasi gagal', style: const TextStyle(color: AppColors.white)),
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
      appBar: AppBar(
        backgroundColor: AppColors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft, color: AppColors.white),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // TOP SECTION
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Buat Akun\nBaru.',
                    style: AppTextStyles.displayLarge.copyWith(fontSize: 38),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Bergabung dengan 2,400+ freelancer Indonesia.',
                    style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textGray),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // BOTTOM SECTION
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.dark,
                borderRadius: BorderRadius.zero,
              ),
              padding: const EdgeInsets.all(28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Role Selector
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _selectedRole = 'client'),
                          child: Container(
                            height: 44,
                            decoration: BoxDecoration(
                              color: _selectedRole == 'client' ? AppColors.red : AppColors.midGray,
                              border: _selectedRole == 'client' ? null : Border.all(color: AppColors.lightGray),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              'Saya Client',
                              style: AppTextStyles.buttonText.copyWith(
                                color: _selectedRole == 'client' ? AppColors.white : AppColors.textGray,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _selectedRole = 'freelancer'),
                          child: Container(
                            height: 44,
                            decoration: BoxDecoration(
                              color: _selectedRole == 'freelancer' ? AppColors.red : AppColors.midGray,
                              border: _selectedRole == 'freelancer' ? null : Border.all(color: AppColors.lightGray),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              'Saya Freelancer',
                              style: AppTextStyles.buttonText.copyWith(
                                color: _selectedRole == 'freelancer' ? AppColors.white : AppColors.textGray,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  
                  KerjainInput(
                    label: 'Nama Lengkap',
                    hint: 'Masukkan nama lengkap',
                    controller: _nameController,
                    errorText: _nameError,
                    onChanged: (val) {
                      if (_nameError != null) setState(() => _nameError = null);
                    },
                  ),
                  const SizedBox(height: 12),
                  
                  KerjainInput(
                    label: 'Email',
                    hint: 'Masukkan email',
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    errorText: _emailError,
                    onChanged: (val) {
                      if (_emailError != null) setState(() => _emailError = null);
                    },
                  ),
                  const SizedBox(height: 12),
                  
                  KerjainInput(
                    label: 'Password',
                    hint: 'Buat password',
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
                  
                  KerjainInput(
                    label: 'Konfirmasi Password',
                    hint: 'Ketik ulang password',
                    controller: _confirmPasswordController,
                    obscureText: _obscureConfirmPassword,
                    errorText: _confirmPasswordError,
                    onChanged: (val) {
                      if (_confirmPasswordError != null) setState(() => _confirmPasswordError = null);
                    },
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureConfirmPassword ? LucideIcons.eyeOff : LucideIcons.eye,
                        color: AppColors.textGray,
                        size: 20,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscureConfirmPassword = !_obscureConfirmPassword;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  Row(
                    children: [
                      SizedBox(
                        height: 24,
                        width: 24,
                        child: Checkbox(
                          value: _acceptedTerms,
                          onChanged: (val) {
                            setState(() {
                              _acceptedTerms = val ?? false;
                            });
                          },
                          activeColor: AppColors.red,
                          checkColor: AppColors.white,
                          side: const BorderSide(color: AppColors.lightGray),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textGray, fontSize: 13),
                            children: [
                              const TextSpan(text: 'Saya setuju dengan '),
                              TextSpan(
                                text: 'Syarat & Ketentuan',
                                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.red, fontSize: 13),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  
                  KerjainButton(
                    label: 'Buat Akun',
                    onPressed: _handleRegister,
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
                  const SizedBox(height: 20),
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Sudah punya akun? ',
                        style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textGray),
                      ),
                      GestureDetector(
                        onTap: () => context.go('/login'),
                        child: Container(
                          decoration: const BoxDecoration(
                            border: Border(
                              bottom: BorderSide(color: AppColors.red, width: 1),
                            ),
                          ),
                          child: Text(
                            'Masuk',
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
          ],
        ),
      ),
    );
  }
}
