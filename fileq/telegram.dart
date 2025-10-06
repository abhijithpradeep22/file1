import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => const MaterialApp(home: TelegramUI());
}

class TelegramUI extends StatelessWidget {
  const TelegramUI({super.key});

  final List<String> messages = const [
    'Hello!', 'Hi!', 'How are you?', 'I am fine!', 'What about you?'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Telegram'), backgroundColor: Colors.blue),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (c, i) => Align(
                alignment: i % 2 == 0 ? Alignment.centerLeft : Alignment.centerRight,
                child: Container(
                  margin: const EdgeInsets.all(4),
                  padding: const EdgeInsets.all(8),
                  color: i % 2 == 0 ? Colors.grey[300] : Colors.blue[200],
                  child: Text(messages[i]),
                ),
              ),
            ),
          ),
          Row(
            children: const [
              Expanded(child: TextField(decoration: InputDecoration(hintText: 'Type...'))),
              Icon(Icons.send),
            ],
          ),
        ],
      ),
    );
  }
}
