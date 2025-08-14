import 'package:flutter/material.dart';

import 'package:tictok_app/constants/colors.dart';

import 'package:tictok_app/features/authentication/widgets/common_app_bar.dart';
import 'package:tictok_app/features/authentication/widgets/common_text_styles.dart';
import 'package:tictok_app/features/authentication/interests_screen_part2.dart';

const interests = [
  "Fashion & beauty",
  "Outdoors",
  "Arts & culture",
  "Animation & comics",
  "Business & finance",
  "Food",
  "Gaming",
  "Travel",
  "Entertainment",
  "Music",
  "Sports",
  "Technology",
  "Science",
  "Education",
  "News",
  "Politics",
  "Health & fitness",
  "Home & garden",
  "Pets & animals",
  "Books & literature",
  "Movies & TV",
  "Photography",
  "Cars & vehicles",
];

class InterestsScreen extends StatefulWidget {
  const InterestsScreen({super.key});

  @override
  State<InterestsScreen> createState() => _InterestsScreenState();
}

class _InterestsScreenState extends State<InterestsScreen> {
  final Set<String> _selected = {};

  void _onTap(String v) {
    setState(() {
      _selected.contains(v) ? _selected.remove(v) : _selected.add(v);
    });
  }

  void _onNext() {
    if (_selected.length < 3) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => InterestsScreenPart2(
          selectedCategories: _selected.toList(),
        ),
      ),
    );
  }

  bool get _valid => _selected.length >= 3;

  @override
  Widget build(BuildContext context) {
    final items = interests.toSet().toList(); // 혹시 중복 제거

    return Scaffold(
      appBar: const TwitterAppBar(),
      body: SafeArea(
        top: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 헤더
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  const Text(
                    "What do you want to see on Twitter?",
                    style: AppTextStyles.headline,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Select at least 3 interests to personalize your Twitter experience. They will be visible on your profile.",
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.35,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
            const Divider(height: 1, color: Color(0xFFE6E6E6)),

            // 그리드
            Expanded(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: items.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    // 높이를 더 주기 위해 비율 조정
                    childAspectRatio: 2.2,
                  ),
                  itemBuilder: (context, i) {
                    final label = items[i];
                    final selected = _selected.contains(label);
                    return _InterestTile(
                      label: label,
                      selected: selected,
                      onTap: () => _onTap(label),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      // 하단 바: 좌측 문구 + 우측 Next pill
      bottomNavigationBar: SafeArea(
        top: false,
        bottom: false,
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: Color(0xFFE6E6E6))),
          ),
          padding: const EdgeInsets.fromLTRB(24, 4, 24, 50),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  _valid ? "Great work 🎉" : "Choose at least 3",
                  style: TextStyle(
                    color: _valid ? Colors.grey[600] : Colors.grey[500],
                    fontSize: 14,
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: _valid ? _onNext : null,
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  backgroundColor: Colors.black,
                  disabledBackgroundColor: Colors.grey[600],
                  disabledForegroundColor: Colors.grey[400],
                  foregroundColor: Colors.white,
                  shape: const StadiumBorder(),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                child: const Text("Next"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InterestTile extends StatelessWidget {
  const _InterestTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const blue = AppColors.linkBlue; // 트위터 블루
    final border = selected ? blue : const Color(0xFFE1E4E8);

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Ink(
        decoration: BoxDecoration(
          color: selected ? blue : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: border, width: 1),
        ),
        child: Stack(
          children: [
            // 텍스트 (좌하단)
            Positioned(
              left: 12,
              bottom: 12,
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: selected ? Colors.white : Colors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            // 선택 체크 (우상단)
            if (selected)
              const Positioned(
                right: 8,
                top: 8,
                child: Icon(
                  Icons.check_circle_rounded,
                  size: 20,
                  color: Colors.white,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
