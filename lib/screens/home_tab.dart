import 'package:flutter/material.dart';
import '../widgets/analysis_card.dart';
import '../widgets/custom_app_bar.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  bool _isExpanded = false;
  final ScrollController _homeScrollController = ScrollController();

  void _scrollToTop() {
    _homeScrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOut,
    );
  }

  void _scrollToBottom() {
    _homeScrollController.animateTo(
      _homeScrollController.position.maxScrollExtent, // 👈 cuộn đến cuối trang
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOut,
    );
  }

  Widget suggestionCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFDAEAFF), // nền #DAEAFF
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Ảnh bóng đèn
          Image.asset("assets/images/idea.png", height: 20),

          const SizedBox(width: 3),

          // Text (dùng Expanded để xuống dòng tốt)
          Expanded(
            child: RichText(
              text: const TextSpan(
                style: TextStyle(
                  color: Colors.black, // chữ đen
                  fontSize: 14,
                  height: 1.35,
                ),
                children: [
                  TextSpan(
                    text: 'Hint: ',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
                  ),
                  TextSpan(
                    text:
                        'You can enter Hiragana, Katakana, or Kanji. The system will automatically create appropriate memory methods.',
                    style: TextStyle(fontWeight: FontWeight.w400, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget leftContentAppBar() {
    return Row(
      children: [
        Image.asset("assets/images/logo.png", height: 28),
        const SizedBox(width: 8),
        const Text(
          "NihonMemo",
          style: TextStyle(
            fontFamily: "Itim",
            color: Color(0xFF58A1FF),
            fontWeight: FontWeight.w500,
            fontSize: 22,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F0F5),
      appBar: CustomAppBar(leftContent: leftContentAppBar()),

      body: SingleChildScrollView(
        controller: _homeScrollController,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // daily funny riddle
            GestureDetector(
              onTap: () {
                setState(() {
                  _isExpanded =
                      !_isExpanded; // 🔹 Đảo trạng thái khi nhấn vào hộp
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 12,
                ),
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFF58A1FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 🔹 Tiêu đề + icon
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const SizedBox(width: 1),
                            Image.asset("assets/images/logo.png", height: 30),
                            const SizedBox(width: 10),
                            const Text(
                              "Daily funny riddle",
                              style: TextStyle(
                                fontFamily: "Itim",
                                fontSize: 18,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),

                        AnimatedRotation(
                          turns: _isExpanded ? 0.5 : 0,
                          duration: const Duration(milliseconds: 300),
                          child: const Icon(
                            Icons.keyboard_arrow_down,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),

                    // 🔹 Nội dung ẩn/hiện
                    AnimatedCrossFade(
                      firstChild: const SizedBox.shrink(),
                      secondChild: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 🔹 Box nền trắng
                          Container(
                            width: double.infinity,
                            margin: const EdgeInsets.only(top: 12, right: 100),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Text(
                              "ダイエットに成功したカモって　なぁに？",
                              style: TextStyle(
                                fontSize: 14,
                                fontFamily: "Itim",
                                color: Colors.black87,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),

                          const SizedBox(height: 8),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            // phần tử bắt đầu từ bên phải qua
                            children: [
                              Container(
                                margin: const EdgeInsets.only(top: 12),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.05),
                                      blurRadius: 4,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: const Text(
                                  "Give me answer",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontFamily: "Nunito_Bold",
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      crossFadeState: _isExpanded
                          ? CrossFadeState.showSecond
                          : CrossFadeState.showFirst,
                      duration: const Duration(milliseconds: 300),
                    ),
                  ],
                ),
              ),
            ),

            // 🔹 Thẻ 2: Memo Reminder
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              //margin: const EdgeInsets.only(bottom: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0xFFF4F8F9),
                    offset: Offset(0, 4),
                    blurRadius: 0,
                    spreadRadius: 1,
                  ),
                ],
              ),

              child: Row(
                children: [
                  Image.asset(
                    "assets/images/logo_reminder.png",
                    // TODO: đổi sang icon/ảnh memo reminder
                    height: 50,
                    width: 50,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Memo Reminder",
                        style: TextStyle(
                          fontSize: 20,
                          fontFamily: "Nunito_Bold2",
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "You have 15 words to review today.",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 🔹 Thẻ 3: Text có highlight màu
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: const TextStyle(fontSize: 16, color: Colors.black87),
                  children: [
                    const TextSpan(
                      text: "What word would you like to memorize with ",
                      style: (TextStyle(
                        color: Color(0xFF313151),
                        fontWeight: FontWeight.w900,
                        fontSize: 20,
                        fontFamily: "Nunito_bold2",
                      )),
                    ),
                    TextSpan(
                      text: "Memo AI",
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF58A1FF), // màu xanh #58A1FF
                        fontSize: 20,
                        fontFamily: "Nunito_bold2",
                      ),
                    ),
                    const TextSpan(
                      text: "?",
                      style: (TextStyle(
                        color: Color(0xFF58A1FF),
                        fontWeight: FontWeight.w900,
                        fontSize: 20,
                        fontFamily: "Nunito_bold2",
                      )),
                    ),
                  ],
                ),
              ),
            ),

            // 🔹 Thanh tìm kiếm với nút "Memo it"
            Container(
              height: 40,
              padding: const EdgeInsets.fromLTRB(14, 0, 0, 0),
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: Color(0xFFAEAEAE), // 🔹 màu viền
                  width: 1, // 🔹 độ dày viền
                ),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Enter a word...",
                        hintStyle: const TextStyle(
                          //fontWeight: FontWeight.w600, // 🔹 in đậm hint text
                          color: Color(
                            0xFFC0BBBB,
                          ), // (tuỳ chọn) chỉnh màu nếu muốn
                        ),
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(vertical: 0),
                        border: InputBorder.none,
                        // 🔹 tắt viền mặc định
                        focusedBorder: InputBorder.none,
                        // 🔹 tắt viền khi focus
                        enabledBorder: InputBorder.none,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      // TODO: xử lý khi nhấn Memo it
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF58A1FF), // xanh #58A1FF
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    child: const Text(
                      "Memo it",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        //fontFamily: "Iter"
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Text(
              "Enter words only, not full sentences",
              style: TextStyle(fontSize: 14, color: Colors.black87),
            ),

            const SizedBox(height: 8),

            suggestionCard(),
            SizedBox(height: 15),
            // thẻ thông tin từ đó bao gồm nút add to note và add to box
            AnalysisCard(onScrollToTop: _scrollToBottom),
          ],
        ),
      ),
    );
  }
}
