import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/app_colors.dart';
import '../services/auth_service.dart';
import '../screens/login_screen.dart';


class RegisterCard extends StatefulWidget {
  const RegisterCard({super.key});

  @override
  State<RegisterCard> createState() => _RegisterCard();
}

class _RegisterCard extends State<RegisterCard> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController(); // 🔹 khai báo ở đây
  bool _obscurePassword = true; // trạng thái ẩn/hiện mật khẩu
  bool _isOtpStep = false; // trạng thái bước OTP
  bool _isVerifying = false; // trạng thái loading

  // Controllers & FocusNodes cho OTP
  final List<TextEditingController> _otpControllers =
  List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _otpFocusNodes =
  List.generate(6, (_) => FocusNode());

  @override
  void dispose() {
    for (var c in _otpControllers) {
      c.dispose();
    }
    for (var f in _otpFocusNodes) {
      f.dispose();
    }
    super.dispose();
  }



  void _onOtpChanged(String value, int index) {
    if (value.isNotEmpty) {
      if (index < 5) {
        FocusScope.of(context).requestFocus(_otpFocusNodes[index + 1]);
      } else {
        // đủ 6 số -> check OTP
        final otp = _otpControllers.map((c) => c.text).join();
        if (otp.length == 6) {
          setState(() => _isVerifying = true);

          // Giả lập chờ verify OTP
          Future.delayed(const Duration(seconds: 2), () {
            setState(() => _isVerifying = false);

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("OTP nhập: $otp")),
            );
          });
        }
      }
    } else {
      if (index > 0) {
        FocusScope.of(context).requestFocus(_otpFocusNodes[index - 1]);
      }
    }
  }

  Widget _buildOtpBox(int index) {
    return SizedBox(
      width: 50,
      height: 55,

      child: TextField(
        controller: _otpControllers[index],
        focusNode: _otpFocusNodes[index],
        textAlign: TextAlign.center,
        maxLength: 1,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(
          counterText: "",
          border: OutlineInputBorder(),
        ),
        onChanged: (value) => _onOtpChanged(value, index),
      ),
    );
  }




  @override
  Widget build(BuildContext context) {
    return  Column(
      mainAxisSize: MainAxisSize.min,
      children: [

      SizedBox(height: 175,),
      Container( // card chính
      //width: double.infinity,
      width: 500,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 1,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none, // cho phép tràn ra ngoài Stack
        children: [
          // Nội dung chính
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 55), // khoảng trống cho logo
              const Text(
                'Are you ready to discover the power of your memory?',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              Row(children: [Text('Email', style: TextStyle(fontSize: 16))]),
              const SizedBox(height: 5),

              TextField(
                controller: _emailController,
                decoration: InputDecoration(
                  hintText: "", // để trống hoặc placeholder
                  enabledBorder: OutlineInputBorder(
                    // Tăng độ dày viền
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                        color: Color(0xFFD1D5DC),
                        width: 1), // màu khi chưa focus
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                        color: Colors.blue,
                        width: 1.5), // màu khi focus
                  ),
                ),
              ),


              const SizedBox(height: 20),

              Row(children: [Text('Password', style: TextStyle(fontSize: 16))]),
              const SizedBox(height: 5),
              // 🔹 Password
              TextField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  labelText: "",
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12), // bo góc khi chưa focus
                    borderSide: const BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12), // bo góc khi focus
                    borderSide: const BorderSide(color: Colors.blue),

                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                ),
              ),

              if (!_isOtpStep) ...[

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity, // ✅ căng ngang 2 bên
                  height: 55,             // ✅ chiều cao 60
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x804260D8), // xanh nhạt
                          offset: Offset(0, 4),     // đổ bóng xuống dưới
                          blurRadius: 0,            // ✅ không nhòe, nét cứng
                          spreadRadius: 1,          // độ dày của bóng
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: () async {
                        // Xử lí trước khi qua OTP
                        final email = _emailController.text.trim();
                        final password = _passwordController.text.trim();

                        if (email.isEmpty || password.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Vui lòng nhập email và mật khẩu")),
                          );
                          return;
                        }

                        // Gọi hàm signUp từ AuthServer
                        final authServer = AuthServer();
                        final res = await authServer.signUp(email: email, password: password);
                        if (res == "User created successfully!") {
                          // đăng ký thành công
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Đăng ký thành công!")),
                          );
                        } else {
                          // đăng ký thất bại
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(": $res")),
                          );
                        }
                        // setState(() {
                        //   _isOtpStep = true; // chuyển sang bước OTP
                        // });
                        // TODO gửi OTP
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4260D8), // ✅ nền xanh
                        foregroundColor: Colors.white, // ✅ chữ trắng
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        elevation: 0, // ❌ tắt bóng mặc định
                      ),
                      child: const Text(
                        "Create new account",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                )

              ] else ...[
                // 🔹 Bước OTP
                const SizedBox(height: 20),
                Row(children: [ Text(
                  "Enter OTP sent to your email",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),]),
                const SizedBox(height: 20),

                // 6 ô nhập OTP
                //
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(6, (i) => _buildOtpBox(i)),
                ),

                const SizedBox(height: 10),

                if (_isVerifying) const CircularProgressIndicator(),

                //const SizedBox(height: 20),


              ],
            ],
          ),

          // Logo tròn
          Positioned(
            top: -80,
            left: 0,
            right: 0,
            child: Material(
              elevation: 4,
              shape: const CircleBorder(),
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Image.asset(
                  "assets/images/logo.png",
                  width: 65,
                  height: 65,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ],
      ),
    ), // card chính

      // Card Already have an account? Sign in
        Container(
          width: 300,
          height: 60,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
          margin: const EdgeInsets.only(top: 4), // cách card chính 1 khoảng
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
              topLeft: Radius.circular(0),
              topRight: Radius.circular(0),
            ),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 1,
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Already have an account? ",
                style: TextStyle(fontSize: 16),
              ),
              TextButton(
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero, // xoá padding thừa
                  minimumSize: const Size(0, 0), // tránh giữ chiều cao lớn
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap, // thu gọn vùng bấm
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  );
                },

                child: const Text(
                  "Sign in",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          )

        ),
        SizedBox(height: 25,),
        const Text(
          "Or connect with",
          style: TextStyle(
            color: Colors.grey,
            decoration: TextDecoration.underline,
            decorationColor: Colors.grey,
            fontWeight: FontWeight.w500,
            fontSize: 15
          ),
        ),        SizedBox(height: 10,),
        // chèn img google.png dạng btn\


        InkWell(
          onTap: () async {
            final authServer = AuthServer();
            await authServer.signInWithGoogle(

            );

            // show SnackBar cho user biết đang xử lý
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Google Sign-In...")),
              );
            }
          },
          borderRadius: BorderRadius.circular(50), // bo tròn InkWell
          child: Container(
            width: 55,  // chiều rộng = chiều cao để thành hình tròn
            height: 55,
            decoration: BoxDecoration(
              shape: BoxShape.circle, // 🔥 hình tròn
              color: AppColors.whileBackground,    // nền trắng
              border: Border.all(color: Colors.white, width: 3),
            ),
            child: Center(
              child: Image.asset(
                "assets/images/google.png",
                width: 30,
                height: 30,
              ),
            ),
          ),
        )




      ]);
  }
}
