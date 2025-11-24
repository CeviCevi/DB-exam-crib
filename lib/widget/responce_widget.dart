import 'package:flutter/material.dart';
import 'package:tester/screen/detail_screen.dart';

class ResponceWidget extends StatelessWidget {
  final String reqest;
  final String responce;
  final int index;
  const ResponceWidget({
    super.key,
    this.reqest = "ошибка",
    this.responce = "ошибка",
    this.index = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
      child: GestureDetector(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                DetailScreen(reqest: reqest, responce: responce),
          ),
        ),
        child: Container(
          width: MediaQuery.of(context).size.width - 40,
          padding: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.lightBlue[400]!),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Вопрос", style: TextStyle(fontWeight: FontWeight.bold)),
              Text(reqest),
              SizedBox(height: 10),
              Text("Ответ", style: TextStyle(fontWeight: FontWeight.bold)),
              Text(responce),
            ],
          ),
        ),
      ),
    );
  }
}
