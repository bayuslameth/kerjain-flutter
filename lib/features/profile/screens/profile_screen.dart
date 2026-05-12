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
    final initials = user?.name.isNotEmpty == true ? user!.name[0].toUpperCase() : 'U';

    void handleLogout() {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: AppColors.dark,
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          title: Text('Keluar?', style: AppTextStyles.headingLarge.copyWith(color: AppColors.white)),
          content: Text('Yakin ingin keluar dari KerjaIn?', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textGray)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('Batal', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.white)),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                context.read<AuthProvider>().logout();
                context.go('/login');
              },
              child: Text('Keluar', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.red)),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: AppColors.dark,
                  border: Border(bottom: BorderSide(color: AppColors.lightGray, width: 1)),
                ),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        CircleAvatar(
                          radius: 44,
                          backgroundColor: AppColors.red,
                          child: Text(initials, style: AppTextStyles.displayLarge.copyWith(fontSize: 28)),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: AppColors.black,
                              border: Border.all(color: AppColors.lightGray, width: 1),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(LucideIcons.camera, color: AppColors.white, size: 14),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(user?.name ?? 'Guest User', style: AppTextStyles.headingLarge.copyWith(fontSize: 18)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: isFreelancer ? AppColors.red : AppColors.midGray,
                      ),
                      child: Text(
                        (user?.role ?? 'client').toUpperCase(),
                        style: AppTextStyles.bodySmall.copyWith(
                          color: isFreelancer ? AppColors.white : AppColors.textGray,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.white),
                        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                        minimumSize: const Size(0, 36),
                      ),
                      child: Text('Edit Profil', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.white)),
                    ),
                  ],
                ),
              ),

              // Stats Row
              if (isFreelancer)
                Row(
                  children: [
                    _buildStatBox('Layanan', '5'),
                    Container(width: 1, height: 80, color: AppColors.lightGray),
                    _buildStatBox('Booking', '24'),
                    Container(width: 1, height: 80, color: AppColors.lightGray),
                    _buildStatBox('Rating', '4.9★'),
                  ],
                ),
              
              const SizedBox(height: 24),
              
              // Informasi
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text('Informasi', style: AppTextStyles.headingLarge.copyWith(fontSize: 16)),
              ),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.dark,
                  border: Border.all(color: AppColors.lightGray, width: 1),
                ),
                child: Column(
                  children: [
                    _buildInfoRow(LucideIcons.mail, 'Email', user?.email ?? '-'),
                    const Divider(height: 1, color: AppColors.lightGray),
                    _buildInfoRow(LucideIcons.phone, 'Telepon', user?.phone ?? '-'),
                    const Divider(height: 1, color: AppColors.lightGray),
                    _buildInfoRow(LucideIcons.fileText, 'Bio', user?.bio ?? 'Belum ada bio.'),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Portofolio Section (freelancer only)
              if (isFreelancer) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Portofolio', style: AppTextStyles.headingLarge.copyWith(fontSize: 16)),
                      TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text('Tambah', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.red)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    return Container(
                      decoration: BoxDecoration(
                        color: AppColors.midGray,
                        border: Border.all(color: AppColors.lightGray, width: 1),
                      ),
                      child: const Icon(LucideIcons.image, color: AppColors.textGray),
                    );
                  },
                ),
                const SizedBox(height: 24),
              ],

              // Menu
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: AppColors.dark,
                  border: Border.all(color: AppColors.lightGray, width: 1),
                ),
                child: Column(
                  children: [
                    if (isFreelancer) ...[
                      _buildMenuItem(LucideIcons.briefcase, 'Layanan Saya'),
                      const Divider(height: 1, color: AppColors.lightGray),
                    ],
                    _buildMenuItem(LucideIcons.star, 'Ulasan Saya'),
                    const Divider(height: 1, color: AppColors.lightGray),
                    _buildMenuItem(LucideIcons.settings, 'Pengaturan'),
                    const Divider(height: 1, color: AppColors.lightGray),
                    _buildMenuItem(LucideIcons.helpCircle, 'Bantuan'),
                    const Divider(height: 1, color: AppColors.lightGray),
                    ListTile(
                      leading: const Icon(LucideIcons.logOut, color: AppColors.red),
                      title: Text('Keluar', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.red, fontSize: 14)),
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

  Widget _buildStatBox(String label, String count) {
    return Expanded(
      child: Container(
        height: 80,
        color: AppColors.dark,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(count, style: AppTextStyles.displayLarge.copyWith(color: AppColors.red, fontSize: 20)),
            const SizedBox(height: 4),
            Text(label, style: AppTextStyles.bodySmall.copyWith(fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.textGray, size: 16),
          const SizedBox(width: 12),
          SizedBox(
            width: 80,
            child: Text(label, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textGray, fontSize: 13)),
          ),
          Expanded(
            child: Text(value, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.white, fontSize: 13)),
          ),
          const Icon(LucideIcons.chevronRight, color: AppColors.textGray, size: 16),
        ],
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: AppColors.textGray),
      title: Text(title, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.white, fontSize: 14)),
      trailing: const Icon(LucideIcons.chevronRight, color: AppColors.textGray, size: 16),
      onTap: () {},
    );
  }
}
