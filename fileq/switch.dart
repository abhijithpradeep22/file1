import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Toggle Demo'),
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
  bool _isSwitched = false;
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(

        backgroundColor: Colors.teal[800],
        title: Text(widget.title),
      ),
      body: Container(
        color: Colors.orange,
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Switch(
              value: _isSwitched,
              onChanged : (bool value){
              setState(() {
                _isSwitched = value;
              });
            },
        ),
        Text(
          _isSwitched ? 'ON' :'OFF',
          style: const TextStyle(
          fontSize: 36,
          color: Colors.black
        )

            ),
            const Text(
              'Heloo',
              style: TextStyle(
                fontSize: 45,
                color: Colors.blue,
              ),
            )
          ],
        ),
      ),
    );
  }
}
