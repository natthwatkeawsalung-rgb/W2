import 'package:flutter/material.dart';

class RectanglePage extends StatefulWidget {
  const RectanglePage({super.key});

  @override
  State<RectanglePage> createState() {
    return RectanglePageState();
  }
}

class RectanglePageState extends State<RectanglePage> {
  int _width = 0;
  int _length = 0;
  int _area = 0;

  TextEditingController _widthctrl = TextEditingController();
  TextEditingController _lengthctrl = TextEditingController();

  final InputDecoration _textFieldStyle = InputDecoration(
    filled: true,
    fillColor: Colors.blue[100],
    border: OutlineInputBorder(),
  );

  void _calRectangle() {
    _width = int.tryParse(_widthctrl.text) ?? 0;
    _length = int.tryParse(_lengthctrl.text) ?? 0;

    setState(() {
      _area = _width * _length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'คำนวณพื้นที่สี่เหลี่ยม',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
        ),
        centerTitle: true,
      ),

      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(6),
            child: Image.network(
              "https://upload.wikimedia.org/wikipedia/commons/1/18/Wongvarit_square.png",
              width: 150,
              height: 150,
            ),
          ),
          Container(
            padding: EdgeInsets.only(left: 50, top: 10, right: 50),
            child: Column(
              children: [
                SizedBox(height: 30),
                Text(
                  'กว้าง $_width ม. ยาว $_length พื้นที่คือ $_area ตร.ม.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.blue,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 30),
                TextField(
                  controller: _widthctrl,
                  decoration: _textFieldStyle.copyWith(
                    label: Text(
                      'ความกว้าง',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    hint: Text('กรอกความกว้าง'),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: _lengthctrl,
                  decoration: _textFieldStyle.copyWith(
                    label: Text(
                      'ความยาว',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    hint: Text('กรอกความยาว'),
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
