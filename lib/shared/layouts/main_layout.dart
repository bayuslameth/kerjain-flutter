import 'package:flutter/material.dart';

import '../widgets/bottom_nav.dart';
import '../../core/constants/app_colors.dart';

import 'package:go_router/go_router.dart';
import '../../core/utils/connectivity_helper.dart';
import '../../core/constants/app_text_styles.dart';

class MainLayout extends StatefulWidget {
  final Widget child;

  const MainLayout({super.key, required this.child});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.toString();
    if (location.startsWith('/home')) return 0;
    if (location.startsWith('/explore')) return 1;
    if (location.startsWith('/bookings')) return 2;
    if (location.startsWith('/messages')) return 3;
    if (location.startsWith('/profile')) return 4;
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/home');
        break;
      case 1:
        context.go('/explore');
        break;
      case 2:
        context.go('/bookings');
        break;
      case 3:
        context.go('/messages');
        break;
      case 4:
        context.go('/profile');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Column(
          children: [
            StreamBuilder<bool>(
              stream: ConnectivityHelper.watchConnectivity(),
              initialData: true,
              builder: (context, snapshot) {
                if (snapshot.hasData && !snapshot.data!) {
                  return Container(
                    width: double.infinity,
                    height: 32,
                    color: AppColors.red,
                    alignment: Alignment.center,
                    child: Text(
                      'Tidak ada koneksi internet',
                      style: AppTextStyles.bodySmall.copyWith(color: AppColors.white, fontWeight: FontWeight.w600),
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
            Expanded(child: widget.child),
          ],
        ),
      ),
      bottomNavigationBar: BottomNav(
        currentIndex: _calculateSelectedIndex(context),
        onTap: (index) => _onItemTapped(index, context),
      ),
    );
  }
}
