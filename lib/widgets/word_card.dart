import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../screens/review_word_screen.dart';

class WordCard extends StatelessWidget {
  final String word;
  final String pronounce;
  final String mean;
  final String type;
  final int numberOfReview = 5;

  static const Color wordColor = Color(0xFF58A1FF);

  const WordCard({
    Key? key,
    required this.word,
    required this.pronounce,
    required this.mean,
    required this.type,
  }) : super(key: key);

  void _openDetail(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ReviewWordScreen(word: word),
      ),
    );
  }

  void showMoreDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text("More options"),
        children: [
          // Move to box
          SimpleDialogOption(
            onPressed: () {
              Navigator.pop(context); // đóng dialog trước
              showMoveToBoxDialog(context);
            },
            child: const Text("Move to box"),
          ),
          // Delete
          SimpleDialogOption(
            onPressed: () {
              Navigator.pop(context);
              showDeleteConfirmDialog(context);
            },
            child: const Text(
              "Delete",
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

// Move to box dialog
  void showMoveToBoxDialog(BuildContext context) {
    final options = [
      {"text": "Nobox", "color": Colors.red},
      {"text": "Review every day", "color": Colors.black},
      {"text": "Review every 3 days", "color": Colors.black},
      {"text": "Review every 1 weeks", "color": Colors.black},
      {"text": "Review every 2 weeks", "color": Colors.black},
      {"text": "Review every 1 months", "color": Colors.black},
      {"text": "Review every 3 months", "color": Colors.black},
    ];

    showDialog(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text("Move to box"),
        children: options.map((item) {
          return SimpleDialogOption(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Moved to ${item['text']}")),
              );
            },
            child: Row(
              children: [
                const Icon(Icons.access_alarm_rounded, size: 20, color: wordColor), // icon
                const SizedBox(width: 8),
                Text(
                  item["text"] as String,
                  style: TextStyle(color: item["color"] as Color),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

// Delete confirm dialog
  void showDeleteConfirmDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Confirm delete"),
        content: const Text("Are you sure you want to delete this item?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), // Cancel
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Item deleted")),
              );
            },
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => _openDetail(context),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Color(0xFFD1D5DC),
              blurRadius: 0.5,
              spreadRadius: 0,
              offset: const Offset(0, 3),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row 1: word + more
            Row(
              children: [
                Expanded(
                  child: Text(
                    word,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: wordColor,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.more_horiz, size: 25),
                  onPressed: () => showMoreDialog(context),
                )
              ],
            ),

            const SizedBox(height: 8),

            // Row 2: icon play + pronounce
            Row(
              children: [
                const Icon(Icons.volume_up, size: 20, color: Colors.blue),
                const SizedBox(width: 6),
                Text(
                    "/$pronounce/",
                    style: TextStyle(color: Colors.black54, fontSize: 15),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // Mean
            Text(
              mean,
              style: const TextStyle(fontSize: 20),
            ),

            //const SizedBox(height: 8),

            // Row 3: type (align right)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () {
                    Fluttertoast.showToast(
                      msg: "Reviewed $numberOfReview times",
                      toastLength: Toast.LENGTH_SHORT,
                      gravity: ToastGravity.BOTTOM,
                      backgroundColor: Colors.blue,
                      textColor: Colors.white,
                      fontSize: 16.0,
                    );
                  },
                  child: Row(
                    children: [
                      const Icon(Icons.remove_red_eye, size: 20, color: wordColor),
                      const SizedBox(width: 8),
                      Text("$numberOfReview reviewed", style: TextStyle(color: Colors.black54,)),
                    ],
                  ),
                ),

                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Color(0xFFD1D5DC), // màu viền
                      width: 0.5,           // độ dày viền
                    ),
                    // boxShadow: [BoxShadow(
                    //   color: Color(0xFFD1D5DC),
                    //   blurRadius: 0.5,
                    //   spreadRadius: 0,
                    //   offset: const Offset(0, 1),
                    // ),]
                  ),
                  child: Text(
                    type,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}



