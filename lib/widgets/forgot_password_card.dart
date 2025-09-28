import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'shake_text.dart';

class ForgotPasswordCard extends StatefulWidget {
  final bool showUpdatePassword; // ✅ nhận flag từ screen
  const ForgotPasswordCard({super.key, this.showUpdatePassword = false});

  @override
  State<ForgotPasswordCard> createState() => _ForgotPasswordCardState();
}

class _ForgotPasswordCardState extends State<ForgotPasswordCard> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  late bool _isStepEmail;
  late bool _isStepUpdatePassword;
  String? _message; // ✅ để hiển thị thông báo
  bool showConfirmPasswordFalse = false;

  @override
  void initState() {
    super.initState();
    _isStepEmail = !widget.showUpdatePassword;
    _isStepUpdatePassword = widget.showUpdatePassword;
  }


  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // 👉 Card chính
          Container(
            width: 500,
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.fromLTRB(20, 60, 20, 20), // chừa khoảng trên cho logo
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Forgot password",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),

                // Step 1: nhập email
                if (_isStepEmail) ...[
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Email", style: TextStyle(color: Colors.black87, fontSize: 16)),
                  ),
                  const SizedBox(height: 5),
                  TextField(
                    controller: _emailController,
                    style: const TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      filled: false, // tắt màu nền bên trong TextField
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.blue),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    height: 55,
                    decoration: BoxDecoration(
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x804260D8),
                          offset: Offset(0, 4),
                          blurRadius: 0,
                          spreadRadius: 1,
                        ),
                      ],
                      borderRadius: BorderRadius.circular(20), // bo góc container luôn
                    ),
                    child: ElevatedButton(
                      onPressed: () async {
                        FocusScope.of(context).unfocus();
                        final email = _emailController.text.trim();
                        if (email.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Please enter your email")),
                          );
                          return;
                        }

                        final authServer = AuthServer();
                        await authServer.resetPassword(email: email);

                        if (context.mounted) {
                          setState(() {
                            _message = "Please check your email to verify";
                            //_isStepEmail = false;
                          });
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4260D8),
                        foregroundColor: Colors.white,
                        elevation: 0, // bỏ elevation vì mình xài boxShadow bên ngoài
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Text(
                        "Continue",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                ],

                if (_message != null) ...[
                  const SizedBox(height: 15),
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50, // nền nhạt
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.blue.shade200),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.info_outline, color: Colors.blue), // icon thông báo
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _message!,
                            style: const TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                // Step 2: nhập mật khẩu mới
                if (_isStepUpdatePassword) ...[
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text("New Password", style: TextStyle(color: Colors.black87, fontSize: 16)),
                  ),
                  const SizedBox(height: 5),
                  TextField(
                    controller: _newPasswordController,
                    obscureText: true,
                    style: const TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      filled: false,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.blue),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Confirm Password", style: TextStyle(color: Colors.black87, fontSize: 16)),
                  ),


                  const SizedBox(height: 5),
                  TextField(
                    controller: _confirmPasswordController,
                    obscureText: true,
                    style: const TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      filled: false,
                      fillColor: const Color(0xFFF7F7F7),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.blue),
                      ),
                    ),
                  ),

                  // Confirm Password không đúng thông báo
                  if (showConfirmPasswordFalse)
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: ShakeText(
                        message: "Confirm Password not match",
                        style: TextStyle(color: Colors.red, fontSize: 16),
                      ),
                    ),

                  const SizedBox(height: 20),

                  Container(
                    width: double.infinity,
                    height: 60,
                    decoration: BoxDecoration(
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x804260D8),
                          offset: Offset(0, 4),
                          blurRadius: 0,
                          spreadRadius: 1,
                        ),
                      ],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: ElevatedButton(
                      onPressed: () async {
                        final newPass = _newPasswordController.text.trim();
                        final confirmPass = _confirmPasswordController.text.trim();

                        if (newPass != confirmPass) {
                          setState(() {
                            showConfirmPasswordFalse = true;
                          });
                          return;
                        }

                        final authServer = AuthServer();
                        await authServer.updatePassword(newPassword: newPass);

                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Password updated successfully")),
                          );
                          Navigator.pop(context);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4260D8), // màu xanh đậm
                        foregroundColor: Colors.white,
                        elevation: 0, // bỏ elevation mặc định
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Text(
                        "Update password",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  )


                ],
              ],
            ),
          ),

          // 👉 Logo tròn trắng nổi lên
          Positioned(
            top: -60,
            left: 0,
            right: 0,
            child: Material(
              elevation: 4,
              shape: const CircleBorder(),
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Image.asset(
                  "assets/images/logo.png",
                  width: 70,
                  height: 70,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
