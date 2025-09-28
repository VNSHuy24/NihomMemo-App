// lib/widgets/custom_app_bar.dart
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget leftContent;
  final Widget? rightContent; // cho phép null
  final int dayStreak = 21 ;
  final Color backgroundColor;

  static const double appBarHeight = 55.0;

  const CustomAppBar({
    Key? key,
    required this.leftContent,
    this.rightContent, // cho phép null
    this.backgroundColor = const Color(0xFFFFFFFF),
  }) : super(key: key);

  Widget unLockProButton(){
    // Nút Unlock Pro
    return InkWell(
      borderRadius: BorderRadius.circular(20), // bo góc ripple
      onTap: () {
        // TODO: xử lý khi bấm nút Unlock Pro
        print("Unlock Pro pressed!");
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFF58A1FF), // #58A1FF
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Image.asset(
              "assets/images/sparkles.png",
              height: 20,
              width: 20,
            ),
            const SizedBox(width: 2.5),
            const Text(
              "Unlock Pro",
              style: TextStyle(
                fontFamily: "Nunito_Bold",
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget streakGroup(){
    return
      // Icon ngọn lửa + số ngày
      Row(
        children:[
          Image.asset(
            "assets/images/fire_icon.png",
            height: 24,
          ),
          const SizedBox(width: 2),
          Text(
            dayStreak.toString(),
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 20,
              color: Colors.black87,
            ),
          ),
        ],
      );
  }

  Widget defaultRightContent(){
    return Row(children: [
      unLockProButton(),
      const SizedBox(width: 8),
      streakGroup(),
    ]);
  }


  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false, // tắt nút back mặc định
      backgroundColor: backgroundColor,
      elevation: 2,
      toolbarHeight: 55,
      surfaceTintColor: Colors.transparent,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Nội dung bên trái: Truyền từ ngoài vào
          leftContent,

          // Sử dụng rightContent nếu có, ngược lại sử dụng defaultRightContent
          rightContent ?? defaultRightContent(),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(appBarHeight);
}
