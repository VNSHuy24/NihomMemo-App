import 'package:flutter/material.dart';
import '../widgets/auth_background.dart';
import '../widgets/login_card.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(child: Stack(
        children: [
          const AuthBackground(), // nền
          Align(
            alignment: Alignment.center,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(0),
              child: const LoginCard(), // gọi widget card đăng ký
            ),
          ),
        ],
      ),
    ));
  }
}