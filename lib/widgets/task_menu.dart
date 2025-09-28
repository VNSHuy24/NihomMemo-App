import 'package:flutter/material.dart';

class TaskMenu extends StatefulWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;

  const TaskMenu({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  State<TaskMenu> createState() => _TaskMenuState();
}

class _TaskMenuState extends State<TaskMenu> {
  final List<_MenuItem> _items = [
    _MenuItem("assets/images/home.png", "assets/images/home_focus.png"),
    _MenuItem("assets/images/note.png", "assets/images/note_focus.png"),
    _MenuItem("assets/images/cards.png", "assets/images/cards_focus.png"),
    _MenuItem("assets/images/write.png", "assets/images/write_focus.png"),
    _MenuItem("assets/images/ranking.png", "assets/images/ranking_focus.png"),
    _MenuItem("assets/images/user.png", "assets/images/user_focus.png")
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60, // ép chiều cao menu cho icon nằm giữa
      decoration: BoxDecoration(
        color: Colors.white,
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.black.withOpacity(0.05),
        //     blurRadius: 6,
        //     offset: const Offset(0, -3),
        //   ),
        // ],
        boxShadow: const [
          BoxShadow(
            color: Color(0xFFD1D5DC),
            offset: Offset(0, -2),
            blurRadius: 0,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: List.generate(_items.length, (index) {
          final item = _items[index];
          final isSelected = widget.selectedIndex == index;

          return GestureDetector(
            onTap: () => widget.onItemSelected(index),
            child: Image.asset(
              isSelected ? item.selectedIcon : item.icon,
              width: 28,
              height: 28,
            ),
          );
        }),
      ),
    );
  }
}

class _MenuItem {
  final String icon;         // 👉 đường dẫn ảnh icon thường
  final String selectedIcon; // 👉 đường dẫn ảnh icon khi được chọn

  _MenuItem(this.icon, this.selectedIcon);
}
