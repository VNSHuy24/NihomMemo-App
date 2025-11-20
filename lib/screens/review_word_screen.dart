import 'package:flutter/material.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/analysis_card.dart';
import '../widgets/drag_drop_word_view.dart';
import '../widgets/small_widget.dart';

class ReviewWordScreen extends StatefulWidget {
  final String word;

  const ReviewWordScreen({
    super.key,
    required this.word,
  });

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




class _ReviewWordScreenState extends State<ReviewWordScreen> {



  Widget leftContent(){
    return Row(children: [
      backButton(context),

      SizedBox(width: 8),
      Text(
        widget.word,
        style: TextStyle(
          fontSize: 20,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    ],);

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        leftContent: leftContent(),
        rightContent: SizedBox(width: 0,),
        backgroundColor: Color(0xFF58A1FF),
      ),
      //body: Text ("hihi"),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: SingleChildScrollView(
          child: Column(
            children: [
              AnalysisCard(
                acction: () {
                  print("Bấm Add to Box");
                },
              ),

              SizedBox(height: 8,),
              DragDropWordView(word: "くうき")
            ],
          )
        ),
      ),
    );
  }
}
