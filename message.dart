class Message {
  final String sender;
  final String text;
  final String? telugu;
  final String time;
  bool translated = false;

  Message(this.sender, this.text, this.time, {this.telugu});

  bool get isMine => sender == 'Me';
  String get displayText => translated ? telugu ?? text : text;
}

// Each chat gets its own list so translation choices stay local.
List<Message> sampleMessages() => [
  Message('Ravi', 'Good morning!', '9:00 AM', telugu: 'శుభోదయం!'),
  Message('Me', 'How are you?', '9:01 AM', telugu: 'మీరు ఎలా ఉన్నారు?'),
  Message(
    'Ravi',
    'I am fine, thank you.',
    '9:02 AM',
    telugu: 'నేను బాగున్నాను, ధన్యవాదాలు.',
  ),
  Message(
    'Ravi',
    'Are you coming to the meeting?',
    '9:03 AM',
    telugu: 'మీరు సమావేశానికి వస్తున్నారా?',
  ),
  Message(
    'Me',
    'Yes, I will be there at 10.',
    '9:04 AM',
    telugu: 'అవును, నేను 10 గంటలకు అక్కడ ఉంటాను.',
  ),
];
