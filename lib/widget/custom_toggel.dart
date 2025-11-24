import 'package:flutter/material.dart';

class CustomToggel extends StatelessWidget {
  final bool value;
  final Function(bool) onChange;
  const CustomToggel({super.key, required this.onChange, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Switch(
            value: value,
            onChanged: onChange,
            activeThumbColor: Colors.blue[400],
          ),

          AnimatedDefaultTextStyle(
            style: TextStyle(
              fontSize: 10,
              color: value ? Colors.blue[400] : Colors.grey[700],
            ),
            duration: Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: Text("Поиск при\nвводе символа"),
          ),
        ],
      ),
    );
  }
}
