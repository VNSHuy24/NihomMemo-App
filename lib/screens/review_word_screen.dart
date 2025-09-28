import 'package:flutter/material.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/analysis_card.dart';

class ReviewWordScreen extends StatefulWidget {
  const ReviewWordScreen({super.key});

  @override
  State<ReviewWordScreen> createState() => _ReviewWordScreenState();
}

Widget reviewButtonTemplate(
    Text text,          // nội dung chính
    int numberOfDay,      // số ngày
    Color backgroundColor,
    Color shadowColor,
    ) {
  return Container(
    width: double.infinity,
    margin: const EdgeInsets.symmetric(vertical: 6),
    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: shadowColor,
          offset: const Offset(0, 4),
          blurRadius: 0,
          spreadRadius: 0,
        ),
      ],
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Center(child: text),
        // const SizedBox(height: 4),
        // Text(
        //   "$numberOfDay ngày",
        //   style: const TextStyle(
        //     color: Colors.white70,
        //     fontSize: 13,
        //   ),
        // ),
      ],
    ),
  );
}


Widget buttonGroup(){
  return Column(
    children: [
      reviewButtonTemplate(
          const Text("Review every day", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          1, Color(0xFF58A1FF), Color(0xFFF5F5F5)),
      reviewButtonTemplate(
          const Text("Review every 3 days", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          1, Color(0xFF58A1FF), Color(0xFFF5F5F5)),
      reviewButtonTemplate(
          const Text("Review every 1 weeks", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          1, Color(0xFF58A1FF), Color(0xFFF5F5F5)),
      reviewButtonTemplate(
          const Text("Review every 2 weeks", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          1, Color(0xFF58A1FF), Color(0xFFF5F5F5)),
      reviewButtonTemplate(
          const Text("Review every 1 months", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          1, Color(0xFF58A1FF), Color(0xFFF5F5F5)),
      reviewButtonTemplate(
          const Text("Review every 3 months", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          1, Color(0xFF58A1FF), Color(0xFFF5F5F5)),
  ]);
}




class _ReviewWordScreenState extends State<ReviewWordScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        leftContent: const Text("くうき",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      //body: Text ("hihi"),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: SingleChildScrollView(
          child: AnalysisCard(accton: buttonGroup()),
        ),
      ),
    );
  }
}
