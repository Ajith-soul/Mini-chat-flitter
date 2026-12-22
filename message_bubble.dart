import 'package:flutter/material.dart';

import 'message.dart';

class MessageBubble extends StatelessWidget {
  final Message message;
  final VoidCallback onTranslate;

  const MessageBubble({
    super.key,
    required this.message,
    required this.onTranslate,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final mine = message.isMine;
    const round = Radius.circular(20);
    const tip = Radius.circular(4);
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * .78,
        ),
        margin: const EdgeInsets.symmetric(vertical: 5),
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
        decoration: BoxDecoration(
          color: mine ? colors.primaryContainer : colors.surfaceContainerHigh,
          borderRadius: BorderRadius.only(
            topLeft: round,
            topRight: round,
            bottomLeft: mine ? round : tip,
            bottomRight: mine ? tip : round,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message.sender,
              style: TextStyle(
                color: colors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 3),
            Text(message.displayText, style: const TextStyle(fontSize: 16)),
            Wrap(
              spacing: 12,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  message.time,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                TextButton(
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                  ),
                  onPressed: message.telugu == null ? null : onTranslate,
                  child: Text(message.translated ? 'English' : 'Translate'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
