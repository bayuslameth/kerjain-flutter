import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../providers/auth_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    
    final authProvider = context.read<AuthProvider>();
    await authProvider.loadUser();
    
    if (!mounted) return;
    if (authProvider.currentUser != null) {
      context.go('/home');
    } else {
      context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'KERJA',
                    style: AppTextStyles.displayLarge.copyWith(fontSize: 36),
                  ),
                  TextSpan(
                    text: '//',
                    style: AppTextStyles.displayLarge.copyWith(
                      fontSize: 36,
                      color: AppColors.red,
                    ),
                  ),
                  TextSpan(
                    text: 'IN',
                    style: AppTextStyles.displayLarge.copyWith(fontSize: 36),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: 40,
              height: 3,
              color: AppColors.red,
            ),
            const SizedBox(height: 32),
            const CircularProgressIndicator(
              color: AppColors.red,
              strokeWidth: 2,
            ),
          ],
        ),
      ),
    );
  }
}
