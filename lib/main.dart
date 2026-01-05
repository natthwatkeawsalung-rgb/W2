import 'package:flutter/material.dart';
import 'rectangle_page.dart';
import 'rankine_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      routes: {
        '/': (context) => MyHomePage(),
        '/rectangle_page': (context) => RectanglePage(),
        '/rankine_page': (context) => RankinePage(),
      },
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 50,),
              Text(
                "แอปคำนวณ",
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold),

              ),
              SizedBox(height: 30),
              TextButton(
                onPressed: () =>
                    Navigator.pushNamed(context, '/rectangle_page'),
                child: Text('คำนวณพื้นที่เหลื่ยม'),
                style: TextButton.styleFrom(
                  backgroundColor: Colors.lightBlue,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.only(
                    left: 125,
                    top: 15,
                    right: 125,
                    bottom: 15,
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextButton(
                onPressed: () =>
                    Navigator.pushNamed(context, '/rankine_page'),
                child: Text('แปลงเซลเซียสเป็นแรงคิน'),
                style: TextButton.styleFrom(
                  backgroundColor: Colors.lightBlue,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.only(
                    left: 105,
                    top: 15,
                    right: 105,
                    bottom: 15,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
