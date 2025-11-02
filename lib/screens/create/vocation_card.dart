import 'package:flutter/material.dart';
import 'package:heroes/models/vocation.dart';
import 'package:heroes/shared/styled_text.dart';
import 'package:heroes/theme.dart';

class VocationCard extends StatelessWidget {
  const VocationCard({
    super.key,
    required this.vocation,
    required this.onSelected,
    required this.isSelected,
  });

  final Vocation vocation;
  final Function(Vocation) onSelected;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onSelected(vocation);
      },
      child: Card(
        color: isSelected ? AppColors.secondary : Colors.transparent,
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Row(
            children: [
              Image.asset(
                'assets/img/vocations/${vocation.image}',
                width: 80,
                colorBlendMode: BlendMode.color,
                color: !isSelected
                    ? Colors.black.withValues(alpha: 0.8)
                    : Colors.transparent,
                fit: BoxFit.cover,
              ),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    StyledHeading(text: vocation.title),
                    StyledText(text: vocation.description),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
