import 'package:flutter/material.dart';

class SmartEmotionField extends StatefulWidget {
  final String initialValue;
  final Function(String) onChanged;

  const SmartEmotionField({
    super.key,
    required this.initialValue,
    required this.onChanged,
  });

  @override
  State<SmartEmotionField> createState() => _SmartEmotionFieldState();
}

class _SmartEmotionFieldState extends State<SmartEmotionField> {
  late final TextEditingController _controller;
  bool _isValid = true;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
    _validate(widget.initialValue);
  }

  void _validate(String value) {
    setState(() {
      if (value.isEmpty) {
        _isValid = true;
      } else {
        _isValid = RegExp(r'^[a-zA-Z\s\p{P}]+$', unicode: true).hasMatch(value);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      decoration: InputDecoration(
        labelText: 'Emotion / Tone',
        hintText: 'e.g. enthusiastic, whisper',
        prefixIcon: Icon(
          Icons.sentiment_satisfied_alt_outlined,
          color: _isValid ? Theme.of(context).primaryColor : Colors.red,
        ),
        suffixIcon: _isValid ? null : const Icon(Icons.error_outline, color: Colors.red),
        helperText: _isValid ? 'Describe the tone of voice' : 'Please use English only',
        helperStyle: TextStyle(color: _isValid ? Colors.grey : Colors.red),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: _isValid ? Colors.grey.shade300 : Colors.red),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: _isValid ? Theme.of(context).primaryColor : Colors.red, width: 2),
        ),
      ),
      onChanged: (val) {
        _validate(val);
        widget.onChanged(val);
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
