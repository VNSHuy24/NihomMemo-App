import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Service quản lý Auth với Supabase
class AuthServer {
  final SupabaseClient _supabase = Supabase.instance.client;

  /// Kiểm tra email hợp lệ
  bool isEmailValid(String email) {
    return RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$").hasMatch(email);
  }

  /// Kiểm tra mật khẩu mạnh
  bool isPasswordStrong(String password) {
    // ít nhất 8 ký tự, có chữ hoa, chữ thường, số, ký tự đặc biệt
    return RegExp(
        r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).{8,}$'
    ).hasMatch(password);
  }

  /// Đăng ký tài khoản mới
  Future<String> signUp({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
        data: {
          "first_name": "",
          "last_name": "",
        },
        emailRedirectTo: "yourapp://login-callback", // hoặc URL web nếu dùng web
      );
      print("User: ${response.user}");
      print("Session: ${response.session}");

      if (response.user != null) {
        if (response.user!.emailConfirmedAt != null) {
          return "⚠️ Tài khoản đã tồn tại và đã xác thực. Vui lòng đăng nhập.";
        } else {
          return "✅ Đăng ký thành công. Vui lòng kiểm tra email để xác thực.";
        }
      }

      if (response.session != null) {
        debugPrint("⚠️ Có session nhưng không có user: ${response.session!.toJson()}");
        return "⚠️ Đăng ký có vấn đề: session tồn tại nhưng không có user.";
      }

      debugPrint("❌ Đăng ký thất bại: Không có user hoặc session.");
      return "❌ Đăng ký thất bại. Vui lòng thử lại sau.";

    } on AuthException catch (e) {
      debugPrint("❌ Supabase AuthException: ${e.message}");
      return "❌ Lỗi đăng ký: ${e.message}";
    } catch (e) {
      debugPrint("⚠️ Exception không xác định: $e");
      return "⚠️ Có lỗi xảy ra: $e";
    }
  }

  /// Đăng nhập bằng email + password
  Future<String> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.session != null) {
        debugPrint("✅ Đăng nhập thành công: ${response.user?.email}");
        return "✅ Đăng nhập thành công: ${response.user?.email}";
      }

      return "❌ Đăng nhập thất bại. Kiểm tra lại email/mật khẩu.";
    } on AuthException catch (e) {
      debugPrint("❌ Supabase AuthException: ${e.message}");
      return "❌ Lỗi đăng nhập: ${e.message}";
    } catch (e) {
      debugPrint("⚠️ Exception không xác định: $e");
      return "⚠️ Có lỗi xảy ra: $e";
    }
  }

  /// Đăng nhập Google OAuth
  Future<void> signInWithGoogle() async {
    await _supabase.auth.signInWithOAuth(
      OAuthProvider.google,
      redirectTo: 'com.example.nihonmemo://login-callback',
    );
  }

  /// Gửi email reset mật khẩu
  /// Gửi mail reset password
  Future<void> resetPassword({required String email}) async {
    try {
      await _supabase.auth.resetPasswordForEmail(
        email,
        redirectTo: 'com.example.nihonmemo://login-callback',
      );
      debugPrint("✅ Reset password email sent to $email");
    } on AuthException catch (e) {
      debugPrint("❌ Supabase AuthException (resetPassword): ${e.message}");
      rethrow;
    } catch (e) {
      debugPrint("⚠️ Exception không xác định (resetPassword): $e");
      rethrow;
    }
  }

  /// Update mật khẩu mới sau khi user bấm link từ email
  Future<void> updatePassword({required String newPassword}) async {
    try {
      final response = await _supabase.auth.updateUser(
        UserAttributes(password: newPassword),
      );
      debugPrint("✅ Password updated for user: ${response.user?.email}");
    } on AuthException catch (e) {
      debugPrint("❌ Supabase AuthException (updatePassword): ${e.message}");
      rethrow;
    } catch (e) {
      debugPrint("⚠️ Exception không xác định (updatePassword): $e");
      rethrow;
    }
  }

}
