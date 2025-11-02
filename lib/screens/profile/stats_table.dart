import 'package:flutter/material.dart';
import 'package:heroes/models/character.dart';
import 'package:heroes/shared/styled_text.dart';
import 'package:heroes/theme.dart';

class StatsTable extends StatefulWidget {
  const StatsTable(this.character, {super.key});

  final Character character;

  @override
  State<StatsTable> createState() => _StatsTableState();
}

class _StatsTableState extends State<StatsTable> {
  double _turns = 0.0;

  Widget _buildTableCell(String value) {
    return TableCell(
      verticalAlignment: TableCellVerticalAlignment.middle,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: StyledHeading(text: value),
      ),
    );
  }

  Widget _buildTableCellButton(
    String title,
    IconData icon,
    VoidCallback onPressed,
  ) {
    return TableCell(
      verticalAlignment: TableCellVerticalAlignment.middle,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: IconButton(
          icon: Icon(icon, color: AppColors.textColor),
          onPressed: onPressed,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Available points
          Container(
            padding: EdgeInsets.all(10),
            color: AppColors.secondary,
            child: Row(
              children: [
                AnimatedRotation(
                  turns: _turns,
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    Icons.star,
                    color: widget.character.points > 0
                        ? Colors.yellow
                        : Colors.grey,
                  ),
                ),

                const SizedBox(width: 20),

                StyledText(text: 'Stats Points Available: '),

                const SizedBox(width: 20),

                Expanded(
                  child: StyledHeading(
                    text: widget.character.points.toString(),
                  ),
                ),
              ],
            ),
          ),

          Table(
            children: widget.character.statsAsFormattedList.map((stat) {
              return TableRow(
                decoration: BoxDecoration(
                  color: AppColors.secondary.withValues(alpha: 0.5),
                ),
                children: [
                  // stats title
                  _buildTableCell(stat['title']!),

                  // stats value
                  _buildTableCell(stat['value']!),

                  _buildTableCellButton(stat['title']!, Icons.arrow_upward, () {
                    _turns += 0.5;
                    setState(() {
                      widget.character.increaseStat(stat['title']!);
                    });
                  }),

                  _buildTableCellButton(
                    stat['title']!,
                    Icons.arrow_downward,
                    () {
                      _turns -= 0.5;
                      setState(() {
                        widget.character.decreaseStat(stat['title']!);
                      });
                    },
                  ),
                ],
              );
            }).toList(),
          ),

          // Stats table
        ],
      ),
    );
  }
}
