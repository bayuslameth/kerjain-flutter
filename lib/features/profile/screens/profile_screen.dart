import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../auth/providers/auth_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;

    final isFreelancer = user?.role == 'freelancer';

    final initials = user?.name.isNotEmpty == true
        ? user!.name[0].toUpperCase()
        : 'U';

    void handleLogout() {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: AppColors.dark,
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          title: Text(
            'Keluar?',
            style: AppTextStyles.headingLarge.copyWith(color: AppColors.white),
          ),
          content: Text(
            'Yakin ingin keluar dari KerjaIn?',
            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textGray),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                'Batal',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.white,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);

                context.read<AuthProvider>().logout();

                context.go('/login');
              },
              child: Text(
                'Keluar',
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.red),
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // =========================
              // PROFILE HEADER
              // =========================
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 32,
                ),
                decoration: BoxDecoration(
                  color: AppColors.dark,
                  border: Border.all(color: AppColors.lightGray, width: 1),
                ),
                child: Column(
                  children: [
                    // avatar
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 92,
                          height: 92,
                          decoration: BoxDecoration(
                            color: AppColors.red,
                            border: Border.all(
                              color: AppColors.lightGray,
                              width: 1,
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              initials,
                              style: AppTextStyles.displayLarge.copyWith(
                                fontSize: 30,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),

                        Positioned(
                          bottom: -2,
                          right: -2,
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: AppColors.midGray,
                              border: Border.all(color: AppColors.lightGray),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              LucideIcons.camera,
                              color: AppColors.white,
                              size: 15,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // name
                    Text(
                      user?.name ?? 'Guest User',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.headingLarge.copyWith(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: 8),

                    // email
                    Text(
                      user?.email ?? '-',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textGray,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // role badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: isFreelancer ? AppColors.red : AppColors.midGray,
                        border: Border.all(
                          color: isFreelancer
                              ? AppColors.red
                              : AppColors.lightGray,
                        ),
                      ),
                      child: Text(
                        (user?.role ?? 'client').toUpperCase(),
                        style: AppTextStyles.bodySmall.copyWith(
                          color: isFreelancer
                              ? AppColors.white
                              : AppColors.textGray,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.lightGray),
                          backgroundColor: AppColors.midGray,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                        ),
                        child: Text(
                          'Edit Profil',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // =========================
              // STATS
              // =========================
              if (isFreelancer)
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.dark,
                    border: Border.all(color: AppColors.lightGray),
                  ),
                  child: Row(
                    children: [
                      _buildStatItem('5', 'Layanan'),
                      _divider(),
                      _buildStatItem('24', 'Booking'),
                      _divider(),
                      _buildStatItem('4.9', 'Rating'),
                    ],
                  ),
                ),

              if (isFreelancer) const SizedBox(height: 20),

              // =========================
              // INFORMATION
              // =========================
              _buildSectionTitle('Informasi'),

              const SizedBox(height: 12),

              Container(
                decoration: BoxDecoration(
                  color: AppColors.dark,
                  border: Border.all(color: AppColors.lightGray),
                ),
                child: Column(
                  children: [
                    _buildInfoTile(
                      icon: LucideIcons.mail,
                      title: 'Email',
                      value: user?.email ?? '-',
                    ),

                    _line(),

                    _buildInfoTile(
                      icon: LucideIcons.phone,
                      title: 'Telepon',
                      value: user?.phone ?? '-',
                    ),

                    _line(),

                    _buildInfoTile(
                      icon: LucideIcons.fileText,
                      title: 'Bio',
                      value: user?.bio ?? 'Belum ada bio.',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // =========================
              // MENU
              // =========================
              _buildSectionTitle('Menu'),

              const SizedBox(height: 12),

              Container(
                decoration: BoxDecoration(
                  color: AppColors.dark,
                  border: Border.all(color: AppColors.lightGray),
                ),
                child: Column(
                  children: [
                    if (isFreelancer) ...[
                      _buildMenuItem(
                        icon: LucideIcons.briefcase,
                        title: 'Layanan Saya',
                      ),
                      _line(),
                    ],

                    _buildMenuItem(
                      icon: LucideIcons.star,
                      title: 'Ulasan Saya',
                    ),

                    _line(),

                    _buildMenuItem(
                      icon: LucideIcons.settings,
                      title: 'Pengaturan',
                    ),

                    _line(),

                    _buildMenuItem(
                      icon: LucideIcons.helpCircle,
                      title: 'Bantuan',
                    ),

                    _line(),

                    _buildMenuItem(
                      icon: LucideIcons.logOut,
                      title: 'Keluar',
                      isLogout: true,
                      onTap: handleLogout,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _divider() {
    return Container(width: 1, height: 72, color: AppColors.lightGray);
  }

  Widget _line() {
    return const Divider(height: 1, thickness: 1, color: AppColors.lightGray);
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title.toUpperCase(),
        style: AppTextStyles.bodySmall.copyWith(
          color: AppColors.textGray,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Expanded(
      child: SizedBox(
        height: 72,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              value,
              style: AppTextStyles.displayLarge.copyWith(
                fontSize: 22,
                color: AppColors.red,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              label,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textGray,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppColors.textGray),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textGray,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  value,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.white,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    bool isLogout = false,
    VoidCallback? onTap,
  }) {
    return ListTile(
      onTap: onTap ?? () {},
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      leading: Icon(
        icon,
        color: isLogout ? AppColors.red : AppColors.textGray,
        size: 20,
      ),
      title: Text(
        title,
        style: AppTextStyles.bodyMedium.copyWith(
          color: isLogout ? AppColors.red : AppColors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Icon(
        LucideIcons.chevronRight,
        color: isLogout ? AppColors.red : AppColors.textGray,
        size: 18,
      ),
    );
  }
}
