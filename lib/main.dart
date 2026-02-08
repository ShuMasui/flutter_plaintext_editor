import 'package:flutter/material.dart';
import 'package:flutter_plaintext_editor/plaintext_editor/plaintext_editor.dart';

/// A simple Flutter Plaintext Editor demo app.

void main() {
  runApp(MaterialApp(home: MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late String _text;
  late int _charCount;
  final EditController _controller = EditController();

  @override
  void initState() {
    super.initState();
    _text = '';
    _charCount = 0;
  }

  @override
  Widget build(BuildContext context) {
    final appBar = AppBar(title: const Text('PlainText Editor Demo'));

    final body = Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Character Count: $_charCount'),
          const SizedBox(height: 16.0),
          Expanded(
            child: PlaintextEditor(
              controller: _controller,
              onChangedLetterCount: (count) {
                setState(() {
                  _charCount = count;
                });
              },
            ),
          ),
          const SizedBox(height: 16.0),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _text = _controller.getText();
              });
              showAboutDialog(
                context: context,
                children: [Text('Current Text:\n$_text')],
              );
            },
            child: const Text('Get Text'),
          ),
        ],
      ),
    );

    return Scaffold(body: body, appBar: appBar);
  }
}
