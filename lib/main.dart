import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'config/app_theme.dart';
import 'config/system_ui.dart';
import 'services/auth_service.dart';

// Screens
import 'screens/login_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/register_screen.dart';
import 'screens/main_screen.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://qgirttbgisscstmbtsuq.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InFnaXJ0dGJnaXNzY3N0bWJ0c3VxIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTQ3MDQ1NzcsImV4cCI6MjA3MDI4MDU3N30.Gi8q_qJ-g7tKzehhnOWwgTt5TIrKjOERFHwj9yupvFM',
  );

  // 🔥 Listen event Supabase
  Supabase.instance.client.auth.onAuthStateChange.listen((data) {
    final event = data.event;

    if (event == AuthChangeEvent.passwordRecovery) {
      // 👉 Khi user click link trong email
      navigatorKey.currentState?.pushReplacement(
        MaterialPageRoute(
          builder: (_) => const ForgotPasswordScreen(showUpdatePassword: true),
        ),
      );
    }

    if (event == AuthChangeEvent.signedIn) {
      // 👉 Khi login thành công → chuyển qua HomeScreen
      navigatorKey.currentState?.pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const MainScreen()),
            (route) => false,
      );
    }

    if (event == AuthChangeEvent.signedOut) {
      // 👉 Khi logout → quay lại LoginScreen
      navigatorKey.currentState?.pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const LoginScreen()),
            (route) => false,
      );
    }
  });

  // 🔹 Ép status bar + navigation bar trắng, icon tối
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.white,
    statusBarIconBrightness: Brightness.dark,
    systemNavigationBarColor: Colors.white,
    systemNavigationBarIconBrightness: Brightness.dark,
  ));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final session = Supabase.instance.client.auth.currentSession;
    return MaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      // 👉 Bọc SafeArea cho toàn bộ app
      builder: (context, child) {
        return SafeArea(
          child: child ?? const SizedBox.shrink(),
        );
      },
      //home: const LoginScreen(),
      //home: const MainScreen(),
      home: session != null ? const MainScreen() : const LoginScreen(),
    );
  }
}
