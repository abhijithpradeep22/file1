import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dropdown Demo',
      home: const MyHomePage(title: 'Dropdown Demo'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // Variable to store selected option
  String _selectedOption = 'Option 1';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red, // AppBar color
        title: Text(widget.title),
      ),
      body: Container(
        color: Colors.red,             // Background color
        padding: const EdgeInsets.all(16), // 16-pixel padding
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Dropdown menu
            DropdownButton<String>(
              value: _selectedOption,         // currently selected option
              items: ['Option 1', 'Option 2', 'Option 3']
                  .map((option) => DropdownMenuItem(
                value: option,
                child: Text(option),
              ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedOption = value!;  // update selected option
                });
              },
            ),
            const SizedBox(height: 20),
            // Display selected option
            Text(
              _selectedOption,
              style: const TextStyle(
                fontSize: 20,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
