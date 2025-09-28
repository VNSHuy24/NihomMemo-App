import 'package:flutter/material.dart';
import '../screens/note_tab_open.dart';

class Course extends StatefulWidget {
  final String title;

  const Course({
    super.key,
    required this.title,
  });

  @override
  State<Course> createState() => _CourseState();
}

class _CourseState extends State<Course> {
  bool isFavorite = false; // ví dụ có trạng thái riêng
  String comment = "Đây là đoạn ngữ pháp N4";
  int total = 5;
  List<String> hashtagList = [
    "#N4",
    "#Learning",
    "#easy",
  ];
  DateTime finalDate = DateTime.now();


  void _openDetail() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => NoteTabOpen(title: widget.title, totalWords: total)),
    );
  }

  void _showMoreMenu() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.star),
              title: Text(isFavorite ? "Rename" : "Delete"),
              onTap: () {
                setState(() {
                  isFavorite = !isFavorite;
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete),
              title: const Text("Xóa"),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Đã xóa")),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget header(){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            // Hình tròn màu
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: Color(0xFF12C135), // đổi màu theo ý
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8), // khoảng cách với text
            Text(
              widget.title,
              style: const TextStyle(
                color: Color(0xFF58A1FF),
                fontSize: 16,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),

        // nút 3 chấm
        GestureDetector(
          onTap: () {
            _showMoreMenu();
          },
          child: const Icon(Icons.more_vert),
        ),
      ],
    );
  }

  Widget totalWordCard(){
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
      decoration: BoxDecoration(
        color: Color(0xFFFDE281),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text("Word count: " + total.toString(),
        style: const TextStyle(fontSize: 16)),
    );
  }

  Widget hashtagCard(String hashtag){
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        color: Color(0xFFDAEAFF),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(hashtag),
    );
  }

  Widget timeCard() {
    return Row(
      children: [
        const Icon(Icons.edit, size: 20, color: Colors.black87), // icon cây viết
        const SizedBox(width: 8),
        Text(
          "${finalDate.day}/${finalDate.month}/${finalDate.year}", // format cơ bản
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget heartButton() {
    return IconButton(
      padding: EdgeInsets.zero,
      icon: Icon(
        isFavorite ? Icons.favorite : Icons.favorite_border, // đổi icon
        color: isFavorite ? Colors.red : Colors.grey,        // đổi màu
      ),
      onPressed: () {
        setState(() {
          isFavorite = !isFavorite; // đảo trạng thái
        });
      },
    );
  }




  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _openDetail, // nhấn vào card mở màn hình mới
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 12),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Color(0xFFD1D5DC),
              blurRadius: 0,
              spreadRadius: 0,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            header(),
            const SizedBox(height: 8),
            Text(comment),
            SizedBox(height: 8),
            totalWordCard(),
            SizedBox(height: 8),
            Row(children: [
              for (String hashtag in hashtagList) hashtagCard(hashtag),
            ],),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                timeCard(),
                heartButton(),
            ],)

          ],
        ),
      ),
    );
  }
}
