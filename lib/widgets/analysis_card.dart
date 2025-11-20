import 'package:flutter/material.dart';

class AnalysisCard extends StatefulWidget {
  final VoidCallback? acction;
  static const verticalSpaceOfComponents = 8.0;
  // Điều khiển cuộn ở trang cha
  final VoidCallback? onScrollToTop;

  const AnalysisCard({super.key, this.acction, this.onScrollToTop});

  @override
  State<AnalysisCard> createState() => _AnalysisCardState();
}

class _AnalysisCardState extends State<AnalysisCard> {
  // trạng thái mở rộng cho từng box
  bool _expandKanji = false;
  bool _expandSentences = false;
  bool _expandTips = false;
  bool _showBoxes = false; // 6 hộp review

  String _word = "くうき";
  String _pronounce = "kuuki";
  String _meaning = "Không khí";
  String _kanji = "空気";

  bool isSelectingBox = false;
  String? selectedBox;

  final List<Map<String, String>> boxData = [
    {"label": "every day", "image": "everyday.png"},
    {"label": "3 days", "image": "3-days.png"},
    {"label": "1 weeks", "image": "1-weeks.png"},
    {"label": "2 weeks", "image": "1-weeks.png"},
    {"label": "1 months", "image": "1-weeks.png"},
    {"label": "3 months", "image": "1-weeks.png"},
  ];

  void _startPutInBox() {
    setState(() {
      isSelectingBox = true;
      selectedBox = null; // reset khi bắt đầu
    });
  }

  void _selectBox(String box) {
    setState(() {
      selectedBox = box;
      isSelectingBox = false; // tắt chọn sau khi xong
    });
  }

  Widget _buildExpandableBox({
    required String title,
    required Color color,
    required bool isExpanded,
    required VoidCallback onTap,
    required Widget content,
  }) {
    return Container(
      //margin: const EdgeInsets.only(bottom: 12),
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
                        ? Icons.expand_more_rounded
                        : Icons.expand_less_rounded,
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
      //margin: const EdgeInsets.symmetric(vertical: 8),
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
              fontWeight: FontWeight.bold,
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

  Widget buttonsAddToNote() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0xFF9EC9FF), // bóng xanh nhạt
            offset: Offset(0, 4), // độ lệch bóng
            blurRadius: 0, // không làm mờ => bóng rõ ràng
            spreadRadius: 0, // không lan rộng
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
    );
  }

  Widget buttonsAddToBox() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
      child: ElevatedButton.icon(
        onPressed: () async {
          // TODO: Thêm vào Box
          setState(() {
            _showBoxes = !_showBoxes;
          });

          await Future.delayed(const Duration(milliseconds: 300));
          widget.onScrollToTop?.call();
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
          elevation: 0, // không bóng mặc định
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(
              color: Color(0xFF58A1FF), // viền xanh
              width: 1,
            ),
          ),
          padding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }

  Widget boxGroup() {
    return AnimatedCrossFade(
      firstChild: const SizedBox.shrink(),
      secondChild: _buildBoxGrid(),
      crossFadeState: _showBoxes
          ? CrossFadeState.showSecond
          : CrossFadeState.showFirst,
      duration: const Duration(milliseconds: 300), // Tốc độ mở ra của các box
    );
  }

  Widget _buildItemInBox(String boxLabel, String imgName) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset("assets/images/" + imgName, height: 34),
        Text(boxLabel, style: TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  /// Hiển thị 6 box phủ full màn hình, mỗi box có nội dung riêng
  Widget _buildBoxGrid() {
    // Danh sách widget con của từng box
    final boxContents = boxData
        .map((item) => _buildItemInBox(item["label"]!, item["image"]!))
        .toList();

    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: GridView.count(
        crossAxisCount: 3, // 3 cột mỗi hàng (tự full ngang)
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 1.5,
        shrinkWrap: true, // cho phép nằm trong scroll cha
        physics: const NeverScrollableScrollPhysics(), // tắt cuộn riêng

        children: List.generate(6, (index) {
          final boxLabel = "${index + 1}";
          final isSelected = selectedBox == boxLabel;

          return GestureDetector(
            onTap: () => _onBoxTap(boxLabel, index),
            child: Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected ? Colors.white : Color(0xFFF1F0F5),
                border: Border.all(color: const Color(0xFFD1D5DC)),
                borderRadius: BorderRadius.circular(10),
              ),
              child: boxContents[index], // 👈 mỗi box có nội dung riêng
            ),
          );
        }),
      ),
    );
  }

  /// Xử lý khi chọn box
  void _onBoxTap(String boxLabel, int index) {
    setState(() {
      selectedBox = boxLabel;
    });

    // Hiển thị hộp thoại xác nhận
    showDialog(
      context: context,
      barrierDismissible: false, // Không cho bấm ra ngoài để tắt
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            "Each word you learn will be reviewed ${boxData[index]["label"]}",
            //style: TextStyle(fontWeight: FontWeight.bold),
          ),
          actionsAlignment: MainAxisAlignment.spaceBetween,
          //actionsPadding: EdgeInsets.zero, // bỏ padding mặc định
          actions: [
            // Nút Cancel
            TextButton(
              style: TextButton.styleFrom(
                minimumSize: const Size(125, 50),
                backgroundColor: Colors.white,
                side: const BorderSide(color: Color(0xFF58A1FF)),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                Navigator.of(context).pop(); // Đóng hộp thoại
              },
              child: const Text(
                "Cancel",
                style: TextStyle(
                  color: Color(0xFF58A1FF),
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                ),
              ),
            ),
            // Nút Memo
            TextButton(
              style: TextButton.styleFrom(
                minimumSize: const Size(125, 50),
                backgroundColor: const Color(0xFF58A1FF),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                Navigator.of(context).pop(); // Đóng hộp thoại
                Future.delayed(const Duration(milliseconds: 300), () {
                  if (mounted) {
                    setState(() {
                      _showBoxes = false;
                    });
                  }
                });
              },
              child: const Text(
                "Memo",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        // padding
        border: Border.all(
          color: Color(0xFF8361FF), // 🔹 viền tím
          width: 2,
        ),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Column(
        children: [
          _buildWordCard(word: _word, pronounce: _pronounce, meaning: _meaning),

          SizedBox(height: AnalysisCard.verticalSpaceOfComponents),
          _buildExpandableBox(
            title: "Phân tích Kanji: $_kanji",
            color: Color(0xFFFEFFEB),
            isExpanded: _expandKanji,
            onTap: () => setState(() => _expandKanji = !_expandKanji),
            content: const Text(
              "Nội dung phân tích Kanji...",
              style: TextStyle(color: Colors.black, fontSize: 14),
            ),
          ),

          SizedBox(height: AnalysisCard.verticalSpaceOfComponents),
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

          SizedBox(height: AnalysisCard.verticalSpaceOfComponents),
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

          SizedBox(height: AnalysisCard.verticalSpaceOfComponents),
          buttonsAddToNote(),

          SizedBox(height: AnalysisCard.verticalSpaceOfComponents + 4),
          buttonsAddToBox(),

          SizedBox(height: AnalysisCard.verticalSpaceOfComponents),
          boxGroup(),
        ],
      ),
    );
  }
}
