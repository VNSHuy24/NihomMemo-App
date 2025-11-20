import 'package:flutter/material.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/word_card.dart';
import '../widgets/small_widget.dart';

class NoteTabOpen extends StatefulWidget {
  final String title;
  final int totalWords;
  static const Color blueMain = Color(0xFF58A1FF);

  const NoteTabOpen({
    super.key,
    required this.title,
    required this.totalWords,
  });

  static const double spaceOfColumn = 8.0;

  @override
  State<NoteTabOpen> createState() => _NoteTabOpenState();
}

class _NoteTabOpenState extends State<NoteTabOpen>{
  String contentSort = "";
  bool isAscending = true;
  Color sortCardBackgroundSate = Colors.white;

  List<String> contentArr = [
    "Số lượt ôn tập",
    "Review every day",
    "Review every 3 days",
    "Review every 1 weeks",
    "Review every 2 weeks",
    "Review every 1 months",
    "Review every 3 months",
  ];


  Row leftContent(){
    return Row(
      children: [
        backButton(context),
        SizedBox(width: 10),

        Text(
          widget.title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white
          )
        ),

      ]
    );
  }


  Widget searchBar() {
    return Container(
      height: 55,
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFFAEAEAE),
          width: 1,
        ),
      ),
      child: const TextField(
        decoration: InputDecoration(
          prefixIcon: Padding(
            padding: EdgeInsets.only(top: 1 ,left: 10, right: 3,bottom: 1), // căn lề icon
            child: ImageIcon(
              AssetImage("assets/images/search.png"),
              size: 14,
              color: Color(0xFFC0BBBB), // nếu icon dạng png đen, có thể recolor
            ),
          ),
          hintText: "Search for your words",
          hintStyle: TextStyle(
            fontWeight: FontWeight.w600,
            color: Color(0xFFC0BBBB),
            fontSize: 17,
          ),
          isDense: true,
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 0),
        ),
      ),
    );
  }

  VoidCallback onPressedAddFolder(BuildContext context) {
    return () {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Add folder button pressed")),
      );
    };
  }


  Widget addFolder() {
    return InkWell(
      onTap: onPressedAddFolder(context),
      borderRadius: BorderRadius.circular(100),
      child: Container(
        width: 55,
        height: 55,
        decoration: const BoxDecoration(
          color: Color(0xFF58A1FF),
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.add_rounded, color: Colors.white, size: 35,),
      ),
    );
  }

  Widget sortCard(String title) {
    return InkWell(
      onTap: () {
        setState(() {
          contentSort = title;
          isAscending = !isAscending;

        });
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
        decoration: BoxDecoration(
          color: contentSort == title
              ? NoteTabOpen.blueMain
              : Colors.white, // chỗ này dùng toán tử 3 ngôi
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: NoteTabOpen.blueMain),
        ),

        child: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: contentSort == title
                ? Colors.white
                : Colors.black,
          ),
        ),
      ),
    );
  }



  Widget rightContent() {
    return Row(
      children: [
        // Ô checklist + text
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: Colors.white, // nền trắng
            borderRadius: BorderRadius.circular(15), // bo nhẹ
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Image.asset(
                "assets/images/checklist.png",
                height: 20,
                width: 20,
              ),
              const SizedBox(width: 4),
              const Text(
                "15 từ",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(width: 6),

        // Icon button add
        InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: () {
            print("Add pressed!");
          },
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: null,
              shape: BoxShape.circle,
            ),
            child: Image.asset(
              "assets/images/add_icon.png",
              height: 30,
            ),
          ),
        ),
      ],
    );
  }

  Widget WordList(){
    return Column(children: [
      WordCard(word: "くうき", pronounce: "kuuki", mean: "Không khí", type: "every day"),
      WordCard(word: "くうき", pronounce: "kuuki", mean: "Không khí", type: "every day"),
      WordCard(word: "くうき", pronounce: "kuuki", mean: "Không khí", type: "every day"),
      WordCard(word: "くうき", pronounce: "kuuki", mean: "Không khí", type: "every day"),
      WordCard(word: "くうき", pronounce: "kuuki", mean: "Không khí", type: "every day"),
    ],);
  }

  Widget sortBar(){
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),

      child: SingleChildScrollView(

        scrollDirection: Axis.horizontal,
        child: Row(children: [
          for (var item in contentArr) ...[
            sortCard(item),
            const SizedBox(width: NoteTabOpen.spaceOfColumn),
          ]
        ])
      ),
    );

  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: CustomAppBar(
        leftContent: leftContent(),
        rightContent: rightContent(),
        backgroundColor: const Color(0xFF58A1FF),
      ),
      backgroundColor: const Color(0xFFF1F0F5),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          searchBar(),
          const SizedBox(height: 8),

          sortBar(),
          const SizedBox(height: 8),

          WordList(),


        ],),
      )
    );
  }

}
