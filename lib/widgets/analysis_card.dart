import 'package:flutter/material.dart';

class AnalysisCard extends StatefulWidget {
  final Widget? accton;

  const AnalysisCard({
    super.key,
    this.accton
  });

  @override
  State<AnalysisCard> createState() => _AnalysisCardState();
}

class _AnalysisCardState extends State<AnalysisCard> {
  // trạng thái mở rộng cho từng box
  bool _expandKanji = false;
  bool _expandSentences = false;
  bool _expandTips = false;

  String _word = "くうき";
  String _pronounce = "kuuki";
  String _meaning = "Không khí";
  String _kanji = "空気";

  Widget _buildExpandableBox({
    required String title,
    required Color color,
    required bool isExpanded,
    required VoidCallback onTap,
    required Widget content,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 tiêu đề + icon
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontFamily: "Nunito_bold",
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: Colors.black87,
                    size: 30,
                  ),
                ],
              ),
              // 🔹 nội dung mở rộng
              AnimatedCrossFade(
                firstChild: const SizedBox.shrink(),
                secondChild: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: content,
                ),
                crossFadeState: isExpanded
                    ? CrossFadeState.showSecond
                    : CrossFadeState.showFirst,
                duration: const Duration(milliseconds: 300),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWordCard({
    required String word,
    required String pronounce,
    required String meaning,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        // Muốn tùy chỉnh cho vừa với hộp chứa nó
        color: const Color(0xFF58A1FF), // 🔹 màu nền #58A1FF
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            word,
            style: const TextStyle(
              fontSize: 25,
              //fontWeight: FontWeight.bold,
              color: Colors.white, // chữ trắng
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "[$pronounce]",
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black,
              //fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "$meaning",
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black,
              //fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget buttonsAdd(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch, // full width
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [
              BoxShadow(
                color: Color(0xFF9EC9FF), // bóng xanh nhạt
                offset: Offset(0, 4),     // độ lệch bóng
                blurRadius: 0,            // không làm mờ => bóng rõ ràng
                spreadRadius: 0,          // không lan rộng
              ),
            ],
          ),
          child: ElevatedButton.icon(
            onPressed: () {
              // TODO: Thêm vào Note
            },
            //icon: const Icon(Icons.note_add, color: Colors.white),
            label: const Text(
              "Add to Note",
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontFamily: "Nunito_bold2",
                fontWeight: FontWeight.w900,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF58A1FF), // màu nền
              elevation: 0, // tắt bóng mặc định của button
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(vertical: 15),
            ),
          ),
        ),


        const SizedBox(height: 14), // khoảng cách giữa 2 nút
        ElevatedButton.icon(
          onPressed: () {
            // TODO: Thêm vào Box
          },
          //icon: const Icon(Icons.archive, color: Color(0xFF58A1FF)),
          label: const Text(
            "Add to Box",
            style: TextStyle(
              color: Color(0xFF58A1FF),
              fontSize: 15,
              fontFamily: "Nunito_bold2",
              fontWeight: FontWeight.w900,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white, // nền trắng
            elevation: 0, // không cần bóng đổ
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide( // viền
                color: Color(0xFF58A1FF),
                width: 1,
              ),
            ),
            padding: const EdgeInsets.symmetric(vertical: 15),
          ),
        )

      ],
    );
  }


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        // padding
        border: Border.all(
          color: Color (0xFF8361FF), // 🔹 viền tím
          width: 2,
        ),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Column(
        children: [
          _buildWordCard(word: _word, pronounce: _pronounce, meaning: _meaning),

          _buildExpandableBox(
            title: "Phân tích Kanji: 空気",
            color: Color(0xFFFEFFEB),
            isExpanded: _expandKanji,
            onTap: () => setState(() => _expandKanji = !_expandKanji),
            content: const Text(
              "Nội dung phân tích Kanji...",
              style: TextStyle(color: Colors.black, fontSize: 14),
            ),
          ),
          _buildExpandableBox(
            title: "Các câu thường gặp",
            color: Color(0xFFFFEBFC),
            isExpanded: _expandSentences,
            onTap: () => setState(() => _expandSentences = !_expandSentences),
            content: const Text(
              "Ví dụ: 空気を読む, 空気が悪い...",
              style: TextStyle(color: Colors.black, fontSize: 14),
            ),
          ),
          _buildExpandableBox(
            title: "Mẹo ghi nhớ",
            color: Color(0xFFEDFCF7),
            isExpanded: _expandTips,
            onTap: () => setState(() => _expandTips = !_expandTips),
            content: const Text(
              "Ghi nhớ bằng hình ảnh, liên tưởng...",


                  style: TextStyle(color: Colors.black, fontSize: 14),
            ),
          ),
          const SizedBox(height: 12),

          // nếu acction thì để acction
          widget.accton ?? buttonsAdd(),
        ],
      ),
    );
  }
}
