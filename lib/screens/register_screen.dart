import 'package:flutter/material.dart';
//import '../widgets/auth_background.dart';
import '../widgets/auth_background.dart';
import '../widgets/register_card.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _enteredFullInformation = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          const AuthBackground(), // nền
          Align(
            alignment: Alignment.center,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(0),
              child: const RegisterCard(), // gọi widget card đăng ký
            ),
          ),
        ],
      ),
    );
  }
}