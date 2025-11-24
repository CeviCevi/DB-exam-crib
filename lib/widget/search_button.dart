import 'package:flutter/material.dart';

class SearchButton extends StatelessWidget {
  final VoidCallback? function;
  const SearchButton({super.key, this.function});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: function,
      icon: Icon(Icons.search, color: Colors.blue[400], size: 20),
      label: Text(
        'Поиск',
        style: TextStyle(
          color: Colors.blue[400],
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: Colors.blue[400]!, width: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      ),
    );
  }
}
