import 'package:flutter/material.dart';
import 'package:tictok_app/constants/colors.dart';
import 'package:tictok_app/features/authentication/widgets/common_app_bar.dart';
import 'package:tictok_app/features/authentication/widgets/common_text_styles.dart';
import 'package:tictok_app/features/authentication/data/detailed_interests_data.dart';

class InterestsScreenPart2 extends StatefulWidget {
  const InterestsScreenPart2({super.key, required this.selectedCategories});
  final List<String> selectedCategories;

  @override
  State<InterestsScreenPart2> createState() => _InterestsScreenPart2State();
}

class _InterestsScreenPart2State extends State<InterestsScreenPart2> {
  final Set<String> _selected = {};

  void _toggle(String v) {
    setState(() {
      _selected.contains(v) ? _selected.remove(v) : _selected.add(v);
    });
  }

  bool get _valid => _selected.isNotEmpty;

  void _onNext() {
    if (!_valid) return;
    // TODO: 다음 단계로 이동
  }

  @override
  Widget build(BuildContext context) {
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
                    "Interests are used to personalize your experience and will be visible on your profile.",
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

            // 본문: 카테고리 섹션들
            Expanded(
              child: ListView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                children: [
                  ...widget.selectedCategories.map((category) {
                    final interests = detailedInterests[category] ?? [];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _SectionTitle(category),
                        const SizedBox(height: 28),
                        ThreeRowChipScroller(
                          items: interests,
                          selected: _selected,
                          onToggle: _toggle,
                        ),
                        const SizedBox(height: 32),
                        if (category != widget.selectedCategories.last)
                          const Divider(height: 1, color: Color(0xFFE6E6E6)),
                        if (category != widget.selectedCategories.last)
                          const SizedBox(height: 32),
                      ],
                    );
                  }).toList(),
                  const SizedBox(height: 80),
                ],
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
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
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

/// 카테고리 타이틀
class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w800,
        color: Colors.black,
      ),
    );
  }
}

/// ====== 간단한 3줄 가로 스크롤 칩 ======
class ThreeRowChipScroller extends StatelessWidget {
  const ThreeRowChipScroller({
    super.key,
    required this.items,
    required this.selected,
    required this.onToggle,
  });

  final List<String> items;
  final Set<String> selected;
  final void Function(String) onToggle;

  @override
  Widget build(BuildContext context) {
    // 3줄로 나누기 (간단하게)
    final itemsPerRow = (items.length / 3).ceil();
    final rows = <List<String>>[];

    for (int i = 0; i < items.length; i += itemsPerRow) {
      final end =
          (i + itemsPerRow < items.length) ? i + itemsPerRow : items.length;
      rows.add(items.sublist(i, end));
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: rows.map((row) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                for (int i = 0; i < row.length; i++) ...[
                  InterestChip(
                    label: row[i],
                    selected: selected.contains(row[i]),
                    onTap: () => onToggle(row[i]),
                  ),
                  if (i != row.length - 1) const SizedBox(width: 12),
                ]
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

/// 트위터 스타일 칩
class InterestChip extends StatelessWidget {
  const InterestChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const blue = AppColors.linkBlue;
    final border = selected ? blue : const Color(0xFFE1E4E8);

    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: onTap,
      child: Ink(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? blue : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: border, width: 1),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: selected ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}
