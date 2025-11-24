import 'package:flutter/material.dart';

class LightBlueTextField extends StatefulWidget {
  final String hintText;
  final TextEditingController controller;
  final bool obscureText;
  final Function(String)? onSubmitted;

  const LightBlueTextField({
    super.key,
    required this.hintText,
    required this.controller,
    this.onSubmitted,
    this.obscureText = false,
  });

  @override
  State<LightBlueTextField> createState() => _LightBlueTextFieldState();
}

class _LightBlueTextFieldState extends State<LightBlueTextField> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller;
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.removeListener(() => setState(() {}));
    super.dispose();
  }

  void _clearText() {
    _controller.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      obscureText: widget.obscureText,
      onSubmitted: widget.onSubmitted,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.lightBlue[50],
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: Colors.blue[200]!, width: 1.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: Colors.blue[400]!, width: 2.0),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: Colors.red, width: 1.0),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: Colors.red, width: 2.0),
        ),
        hintText: widget.hintText,
        hintStyle: TextStyle(
          color: Colors.blue[600]!.withAlpha((255 * 0.5).toInt()),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        suffixIcon: _controller.text.isNotEmpty
            ? IconButton(
                icon: Icon(Icons.clear, color: Colors.blue[400], size: 20),
                onPressed: _clearText,
              )
            : null,
      ),
      style: TextStyle(color: Colors.blue[900], fontSize: 16),
    );
  }
}
