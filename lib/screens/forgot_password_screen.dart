import 'package:flutter/material.dart';
import 'package:nihonmemo/widgets/forgot_password_card.dart';
import '../widgets/auth_background.dart';
import '../widgets/login_card.dart';

class ForgotPasswordScreen extends StatefulWidget {
  final bool showUpdatePassword;

  const ForgotPasswordScreen({super.key, this.showUpdatePassword = false});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const AuthBackground(),
          Align(
            alignment: Alignment.center,
            child: SingleChildScrollView(
              child: ForgotPasswordCard(
                showUpdatePassword: widget.showUpdatePassword,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
