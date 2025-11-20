import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class DragDropWordView extends StatefulWidget {
  final String word;

  const DragDropWordView({super.key, required this.word});

  @override
  State<DragDropWordView> createState() => _DragDropWordViewState();
}

class _DragDropWordViewState extends State<DragDropWordView> {
  // Code cứng danh sách 6 ô
  final List<String?> _boxesName = [
    "days",
    "3 days",
    "1 weeks",
    "2 weeks",
    "1 months",
    "3 months",
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Từ cần kéo
        Draggable<String>(
          data: widget.word,
          feedback: _buildWordBox(widget.word, Colors.blueAccent),
          childWhenDragging: _buildWordBox(widget.word, Colors.grey),
          child: _buildWordBox(widget.word, Colors.blue),
        ),

        const SizedBox(height: 24),

        // Grid 6 hộp
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _boxesName.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            return _buildDropBox(index);
          },
        ),

        SizedBox(height: 4),
        tutorialCard(),

      ],
    );
  }

  Widget tutorialCard() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 0),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Color(0xFFDAEAFF),
        borderRadius: BorderRadius.circular(12),
        // border: Border.all(color: Colors.orange, width: 0),
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.black.withOpacity(0.1),
        //     blurRadius: 6,
        //     offset: const Offset(0, 3),
        //   ),
        // ],
      ),
      child: Row(
        children: const [
          Icon(Icons.touch_app, color: Color(0xFF3A85BD), size: 28),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              "Move from into the box to select repeat time",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }


  /// Hàm build một ô DragTarget
  Widget _buildDropBox(int index) {
    return GestureDetector(
      onTap: () {
        // ScaffoldMessenger.of(context).showSnackBar(
        //   const SnackBar(content: Text("Move the card into the box")),
        // );
        Fluttertoast.showToast(
          msg: "Move the card into the box",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
          backgroundColor: Colors.blue,
          textColor: Colors.white,
          fontSize: 16.0,
        );
      },
      child: DragTarget<String>(
        onWillAccept: (data) => true,
        onAccept: (data) {
          setState(() {
            _boxesName[index] = data;
          });
        },
        builder: (context, candidateData, rejectedData) {
          return Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black54),
              borderRadius: BorderRadius.circular(8),
              color: candidateData.isNotEmpty
                  ? Colors.green[100]
                  : Colors.grey[200],
            ),
            child: Text(
              _boxesName[index] ?? "",
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
          );
        },
      ),
    );
  }

  /// Hàm build ô chữ (drag)
  Widget _buildWordBox(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 18),
      ),
    );
  }
}
