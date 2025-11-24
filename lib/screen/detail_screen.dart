import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final String reqest;
  final String responce;
  const DetailScreen({super.key, this.reqest = "null", this.responce = "null"});

  @override
  Widget build(BuildContext context) {
    TextStyle style1 = TextStyle(fontSize: 25);
    TextStyle style2 = style1.copyWith(fontWeight: FontWeight.bold);
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue[400]),
      body: GestureDetector(
        onDoubleTap: () => Navigator.pop(context),
        child: SingleChildScrollView(
          child: Row(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 10),
                    Text("ВОПРОС", style: style2),
                    Text(reqest, style: style1),
                    SizedBox(height: 40),
                    Text("ОТВЕТ", style: style2),
                    Text(responce, style: style1),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
