import 'package:flutter/material.dart';

import 'message.dart';
import 'message_bubble.dart';

void main() => runApp(const MiniChat());

class MiniChat extends StatefulWidget {
  const MiniChat({super.key});

  @override
  State<MiniChat> createState() => _MiniChatState();
}

class _MiniChatState extends State<MiniChat> {
  bool dark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Chat',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xff006b62),
        brightness: dark ? Brightness.dark : Brightness.light,
        fontFamilyFallback: const ['NotoTelugu'],
      ),
      home: ChatScreen(onThemeChange: () => setState(() => dark = !dark)),
    );
  }
}

class ChatScreen extends StatefulWidget {
  final VoidCallback onThemeChange;
  const ChatScreen({super.key, required this.onThemeChange});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final messages = sampleMessages();
  final input = TextEditingController();
  final scroll = ScrollController();

  void send() {
    final text = input.text.trim();
    if (text.isEmpty) return;

    String? translation;
    for (final sample in messages.take(5)) {
      if (sample.text == text) translation = sample.telugu;
    }
    final time = TimeOfDay.now().format(context);
    setState(() {
      messages.add(Message('Me', text, time, telugu: translation));
    });
    input.clear();

    // In a reversed list, offset zero is always the newest message.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && scroll.hasClients) {
        scroll.animateTo(
          0,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    input.dispose();
    scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.forum_rounded),
        titleSpacing: 0,
        title: const Text('Mini Chat'),
        actions: [
          IconButton(
            tooltip: dark ? 'Light mode' : 'Dark mode',
            icon: Icon(dark ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onThemeChange,
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    controller: scroll,
                    reverse: true,
                    padding: const EdgeInsets.all(16),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final message = messages[messages.length - 1 - index];
                      return MessageBubble(
                        message: message,
                        onTranslate: () => setState(() {
                          message.translated = !message.translated;
                        }),
                      );
                    },
                  ),
                ),
                Composer(input: input, onSend: send),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Composer extends StatelessWidget {
  final TextEditingController input;
  final VoidCallback onSend;
  const Composer({super.key, required this.input, required this.onSend});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: input,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => onSend(),
              decoration: const InputDecoration(
                hintText: 'Type a message',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(24)),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          FilledButton(onPressed: onSend, child: const Text('Send')),
        ],
      ),
    );
  }
}
