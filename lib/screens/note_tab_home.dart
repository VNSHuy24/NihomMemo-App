import 'package:flutter/material.dart';
import 'note_tab_open.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/course.dart';

class NoteTabHome extends StatefulWidget {
  const NoteTabHome({super.key});
  static const double spaceOfColumn = 8.0;

  @override
  State<NoteTabHome> createState() => _NoteTabHomeState();
}

class _NoteTabHomeState extends State<NoteTabHome>{
  String contentSort = "";
  bool isAscending = true;
  List<String> contentArr = ["Name", "Date", "Favourite"];


  Row appBarContent(){
    String title = "Your Notes";
    return Row(
      children: [
        Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ]
    );
  }


  Widget searchBar() {
    return Container(
      height: 55,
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
          hintText: "Search for your notes",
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
          if (contentSort == title) {
            // nếu nhấn lại cùng 1 cột → đảo chiều
            isAscending = !isAscending;
          } else {
            // đổi cột khác → set lại sort mặc định
            contentSort = title;
            isAscending = true;
          }
        });
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 8, 0, 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFAEAEAE)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              contentSort == title
                  ? (isAscending ? Icons.arrow_upward : Icons.arrow_downward)
                  : Icons.import_export,
              size: 18,
              color: Colors.grey[700],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: CustomAppBar(leftContent: appBarContent()),
      backgroundColor: const Color(0xFFF1F0F5),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [

          Row (children: [
            Expanded(child: searchBar()),
            const SizedBox(width: 10),
            addFolder(),
          ],),

          const SizedBox(height: NoteTabHome.spaceOfColumn),
          Row(children: [
            Expanded(child: sortCard(contentArr[0])),
            const SizedBox(width: 10),
            Expanded(child: sortCard(contentArr[1])),
            const SizedBox(width: 10),
            Expanded(child: sortCard(contentArr[2])),
          ],),

          const SizedBox(height: NoteTabHome.spaceOfColumn),
          Course(title: "Ngữ pháp N4 –  てしまう",), // Vậy làm sao để mở ra mà không mất
          Course(title: "Ngữ pháp N4 –  てしまう"),
          Course(title: "Ngữ pháp N4 –  てしまう"),
          Course(title: "Ngữ pháp N4 –  てしまう"),
          Course(title: "Ngữ pháp N4 –  てしまう"),




        ],),
      )
    );
  }

}
