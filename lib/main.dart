import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(QuoteApp());

class QuoteApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(theme: ThemeData.dark(), home: QuoteHome());
  }
}

class QuoteHome extends StatefulWidget {
  @override
  _QuoteHomeState createState() => _QuoteHomeState();
}

class _QuoteHomeState extends State<QuoteHome> {
  final List<String> quotes = [
    "The only way to do great work is to love what you do.",
    "Success is not final, failure is not fatal.",
    "Believe you can and you're halfway there."
  ];
  String currentQuote = "Tap the button to start!";

  void nextQuote() {
    setState(() {
      currentQuote = quotes[Random().nextInt(quotes.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.format_quote, size: 50, color: Colors.blue),
            Text(currentQuote, style: TextStyle(fontSize: 24, fontStyle: FontStyle.italic), textAlign: TextAlign.center),
            SizedBox(height: 40),
            ElevatedButton(onPressed: nextQuote, child: Text("New Quote"))
          ],
        ),
      ),
    );
  }
}