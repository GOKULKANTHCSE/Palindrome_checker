import 'package:flutter/material.dart';

void main() => runApp(
  MaterialApp(
    title: 'Material App',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(primarySwatch: Colors.blue),
    home: HomePage(),
  ),
);

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _controller = TextEditingController();
  String _result = '';

  bool isPalindrome(String text) {
    String cleanText =
        text.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '').toLowerCase();
    return cleanText == cleanText.split('').reversed.join('');
  }

  void _palindrome() {
    String input = _controller.text;
    if (input.isEmpty) {
      setState(() {
        _result = "Please enter a Text";
      });
    } else {
      setState(() {
        _result =
            isPalindrome(input)
                ? "'$input' is palindrome"
                : "'$input' is not a palindrome";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Center(
          child: const Text(
            'PALINDROME CHECKER',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 25,
              color: Colors.black,
              wordSpacing: 2.0,
              letterSpacing: 2.0,
            ),
          ),
        ),
        backgroundColor: Colors.amber[500],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Enter and check palindrome or Not",
              style: TextStyle(fontSize: 20, color: Colors.black),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                autocorrect: true,
                controller: _controller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: BorderSide(
                      color: Colors.white,
                      width: 20.0,
                      style: BorderStyle.solid,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                SizedBox(width: MediaQuery.of(context).size.width * 0.20),
                ElevatedButton(
                  onPressed: _palindrome,
                  child: Text(
                    "Check",
                    style: TextStyle(fontSize: 20, color: Colors.black),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                  ),
                ),
                SizedBox(width: 20.0),
                ElevatedButton(
                  onPressed: () {
                    _controller.clear();
                    setState(() {
                      _result = '';
                    });
                  },
                  child: Text(
                    'Clear',
                    style: TextStyle(fontSize: 20, color: Colors.black),
                  ),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text(
              _result,
              style: TextStyle(
                fontSize: 20,
                color: isPalindrome(_result) ? Colors.red : Colors.green,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.combine([TextDecoration.underline]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
