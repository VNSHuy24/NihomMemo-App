import 'package:flutter/material.dart';
import 'package:nihonmemo/screens/note_tab.dart';
import '../widgets/task_menu.dart'; // 👉 gọi TaskMenu
import 'home_tab.dart';
import 'note_tab_home.dart';
import 'profile_tab.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomeTab(),
    NoteTab(),
    Center(child: Text("Flashcard Tab")),   // TODO: tạo file flashcard_tab.dart
    Center(child: Text("Writer Tab")),      // TODO: tạo file writer_tab.dart
    Center(child: Text("Rank Tab")),        // TODO: tạo file rank_tab.dart
    ProfileTab(),     // TODO: tạo file profile_tab.dart
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F0F5), // ✅ nền mới


      // 👉 Body theo tab (bọc SafeArea để tránh tràn)
      body: SafeArea(
        child: _pages[_selectedIndex],
      ),

      // 👉 TaskMenu (thanh tab dưới)
      bottomNavigationBar: TaskMenu(
        selectedIndex: _selectedIndex,
        onItemSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
