import 'package:flutter/material.dart';
import '../config/app_colors.dart';

// Nền chung cho trang auth (login/register)
class AuthBackground extends StatelessWidget {
  const AuthBackground({super.key});


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            // 🔹 Nền xám mặc định
            Positioned.fill(
              child: Container(color: AppColors.whileBackground),
            ),

            // 🔹 Ảnh trên chiếm chiều cao theo width màn hình
            Container(
              height: MediaQuery.of(context).size.width,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/auth.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
