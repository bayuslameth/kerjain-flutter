import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

import 'core/constants/app_colors.dart';
import 'core/network/api_client.dart';
import 'core/storage/local_storage.dart';
import 'features/auth/providers/auth_provider.dart';
import 'features/auth/repositories/auth_repository.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/auth/screens/register_screen.dart';
import 'features/auth/screens/splash_screen.dart';
import 'shared/layouts/main_layout.dart';
import 'features/home/screens/home_screen.dart';
import 'features/explore/screens/explore_screen.dart';
import 'features/bookings/screens/booking_list_screen.dart';
import 'features/messages/screens/message_list_screen.dart';
import 'features/profile/screens/profile_screen.dart';
import 'features/services/screens/service_detail_screen.dart';
import 'features/bookings/screens/booking_detail_screen.dart';
import 'features/services/screens/service_form_screen.dart';
import 'features/notifications/screens/notification_screen.dart';

// TODO: Firebase & FCM Setup
// 1. Create Firebase project at console.firebase.google.com
// 2. Add Android app with package name com.kerjain.app
// 3. Download google-services.json -> android/app/
// 4. Add to android/build.gradle: classpath 'com.google.gms:google-services:4.4.0'
// 5. Add to android/app/build.gradle: apply plugin: 'com.google.gms.google-services'

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // TODO: uncomment when firebase is configured
  // await NotificationService.initialize();
  
  final localStorage = LocalStorage();
  final apiClient = ApiClient(storage: localStorage);
  final authRepository = AuthRepository(apiClient: apiClient, localStorage: localStorage);
  
  runApp(MyApp(authRepository: authRepository));
}

class MyApp extends StatelessWidget {
  final AuthRepository authRepository;

  MyApp({super.key, required this.authRepository});

  late final GoRouter _router = GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final authProvider = context.read<AuthProvider>();
      final isLoggedIn = authProvider.currentUser != null;
      final isAuthRoute = state.matchedLocation == '/login' || state.matchedLocation == '/register';
      final isSplash = state.matchedLocation == '/';

      if (!isLoggedIn && !isAuthRoute && !isSplash) {
        return '/login';
      }
      if (isLoggedIn && isAuthRoute) {
        return '/home';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return MainLayout(child: child);
        },
        routes: [
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/explore',
            builder: (context, state) => const ExploreScreen(),
          ),
          GoRoute(
            path: '/bookings',
            builder: (context, state) => const BookingListScreen(),
          ),
          GoRoute(
            path: '/messages',
            builder: (context, state) => const MessageListScreen(),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/services/create',
        builder: (context, state) => const ServiceFormScreen(isEdit: false),
      ),
      GoRoute(
        path: '/services/edit/:id',
        builder: (context, state) {
          final id = state.pathParameters['id'];
          return ServiceFormScreen(isEdit: true, id: id);
        },
      ),
      GoRoute(
        path: '/services/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return ServiceDetailScreen(id: id);
        },
      ),
      GoRoute(
        path: '/bookings/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return BookingDetailScreen(id: id);
        },
      ),
      GoRoute(
        path: '/notifications',
        builder: (context, state) => const NotificationScreen(),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(authRepository: authRepository),
        ),
      ],
      child: MaterialApp.router(
        title: 'KerjaIn',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: AppColors.black,
          fontFamily: GoogleFonts.dmSans().fontFamily,
          useMaterial3: true,
        ),
        routerConfig: _router,
      ),
    );
  }
}
