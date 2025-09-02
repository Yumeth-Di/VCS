import 'package:flutter/material.dart';

class BotMessage extends StatefulWidget {
  final String text;

  const BotMessage({super.key, required this.text});

  @override
  State<BotMessage> createState() => _BotMessageState();
}

class _BotMessageState extends State<BotMessage> {
  String _visibleText = "";
  int _charIndex = 0;

  @override
  void initState() {
    super.initState();
    _startTyping();
  }

  void _startTyping() async {
    while (_charIndex < widget.text.length) {
      await Future.delayed(const Duration(milliseconds: 30)); // typing speed
      if (!mounted) return;
      setState(() {
        _visibleText += widget.text[_charIndex];
        _charIndex++;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[300]?.withOpacity(0.85),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        _visibleText,
        style: const TextStyle(color: Colors.black),
      ),
    );
  }
}
