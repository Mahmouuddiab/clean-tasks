import 'package:flutter/material.dart';
import '../../domain/entities/task.dart';

class TaskTile extends StatelessWidget {
  const TaskTile({
    required this.task,
    required this.onChanged,
    super.key,
  });

  final Task task;
  final ValueChanged<bool?> onChanged;

  static const Color _primaryColor = Color(0xFF246B5B);
  static const Color _textColor = Color(0xFF202923);

  @override
  Widget build(BuildContext context) {
    final isCompleted = task.isCompleted;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: isCompleted
            ? const Color(0xFFF8FAF9)
            : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isCompleted
              ? const Color(0xFFE5ECE9)
              : const Color(0xFFEDF0EE),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.025),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: () => onChanged(!isCompleted),
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 17,
            ),
            child: Row(
              children: [
                _CompletionButton(
                  isCompleted: isCompleted,
                  onTap: () => onChanged(!isCompleted),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isCompleted
                          ? const Color(0xFF9AA49F)
                          : _textColor,
                      decoration: isCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                      decorationColor: const Color(0xFF9AA49F),
                    ),
                    child: Text(
                      task.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  transitionBuilder: (child, animation) {
                    return ScaleTransition(
                      scale: animation,
                      child: child,
                    );
                  },
                  child: Icon(
                    isCompleted
                        ? Icons.check_circle_rounded
                        : Icons.arrow_forward_ios_rounded,
                    key: ValueKey(isCompleted),
                    color: isCompleted
                        ? _primaryColor
                        : const Color(0xFFB7C0BB),
                    size: isCompleted ? 19 : 14,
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

class _CompletionButton extends StatelessWidget {
  const _CompletionButton({
    required this.isCompleted,
    required this.onTap,
  });

  final bool isCompleted;
  final VoidCallback onTap;

  static const Color _primaryColor = Color(0xFF246B5B);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        width: 25,
        height: 25,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isCompleted
              ? _primaryColor
              : Colors.transparent,
          border: Border.all(
            color: isCompleted
                ? _primaryColor
                : const Color(0xFFCBD4CF),
            width: 1.7,
          ),
        ),
        child: isCompleted
            ? const Icon(
          Icons.check_rounded,
          color: Colors.white,
          size: 17,
        )
            : null,
      ),
    );
  }
}
