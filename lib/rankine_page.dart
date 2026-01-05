import 'package:flutter/material.dart';

class RankinePage extends StatefulWidget {
  const RankinePage({super.key});

  @override
  State<RankinePage> createState() {
    return RankinePageState();
  }
}

class RankinePageState extends State<RankinePage> {
  double c = 0;
  double rankine = 0;

  TextEditingController celsius = TextEditingController();

  final InputDecoration _textFieldStyle = InputDecoration(
    filled: true,
    fillColor: Colors.blue[100],
    border: OutlineInputBorder(),
  );

  void _calRectangle() {
     c = double.tryParse(celsius.text) ?? 0;

    setState(() {
      rankine = (c*1.8) + 491.67;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'แปลงเซลเซียลเป็นแรงคิน',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          SizedBox(height: 20,),
          Text('°C -> °R',style: TextStyle(
            fontSize: 50,
          ),),
          Container(
            padding: EdgeInsets.only(left: 50, top: 10, right: 50),
            child: Column(
              children: [
                SizedBox(height: 30),
                Text(
                  '$c °C แรงคินเท่ากับ $rankine °R ',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.blue,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 30),
                TextField(
                  controller: celsius,
                  decoration: _textFieldStyle.copyWith(
                    label: Text(
                      'เซลเซียส',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    hint: Text('กรอกองศาเซลเซียส'),
                  ),
                ),
                SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () => _calRectangle(),
                  child: Text('คำนวณ'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[700],
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.only(
                      left: 125,
                      top: 15,
                      right: 125,
                      bottom: 15,
                    ),
                    textStyle: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}