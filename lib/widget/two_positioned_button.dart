import 'package:flutter/material.dart';

class CompactModeSwitch extends StatelessWidget {
  final bool isSearchingQuestions;
  final VoidCallback onToggle;

  const CompactModeSwitch({
    super.key,
    required this.isSearchingQuestions,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: isSearchingQuestions
          ? "Переключить на задачи"
          : "Переключить на вопросы",
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSearchingQuestions
                ? Colors.blue[400]!
                : Colors.green[400]!,
            width: 1.5,
          ),
          color: Colors.blue[50],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onToggle,
            borderRadius: BorderRadius.circular(8),
            child: Stack(
              alignment: Alignment.center,
              children: [
                AnimatedContainer(
                  duration: Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    color: isSearchingQuestions
                        ? Colors.blue[100]?.withAlpha((255 * 0.3).toInt())
                        : Colors.green[100]?.withAlpha((255 * 0.3).toInt()),
                  ),
                ),

                AnimatedSwitcher(
                  duration: Duration(milliseconds: 300),
                  child: Icon(
                    isSearchingQuestions ? Icons.quiz : Icons.assignment,
                    key: ValueKey(isSearchingQuestions),
                    color: isSearchingQuestions
                        ? Colors.blue[600]
                        : Colors.green[600],
                    size: 18,
                  ),
                ),
                // Индикатор в углу
                Positioned(
                  bottom: 1,
                  right: 0,
                  left: 0,
                  child: Container(
                    alignment: Alignment.center,
                    child: Center(
                      child: Text(
                        !isSearchingQuestions ? "задачи" : "вопросы",
                        style: TextStyle(
                          fontSize: 7,
                          color: isSearchingQuestions
                              ? Colors.blue[600]
                              : Colors.green[600],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
