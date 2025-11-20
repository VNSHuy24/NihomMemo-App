import 'package:flutter/material.dart';
import 'note_tab_home.dart';
import 'note_tab_open.dart';

class NoteTab extends StatelessWidget {
  const NoteTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Navigator(
      onGenerateRoute: (settings) {
        if (settings.name == '/open') {
          final course = settings.arguments as String;
          return MaterialPageRoute(
            builder: (context) => NoteTabOpen(title: "hello", totalWords: 5,),
          );
        }
        return MaterialPageRoute(
          builder: (context) => const NoteTabHome(),
        );
      },
    );
  }
}
