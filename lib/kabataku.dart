import 'package:flutter/material.dart';

void main() => runApp(KabatakuApp());

class KabatakuApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kalkulator Kabataku',
      home: KabatakuCalculator(),
    );
  }
}

class KabatakuCalculator extends StatefulWidget {
  @override
  _KabatakuCalculatorState createState() => _KabatakuCalculatorState();
}

class _KabatakuCalculatorState extends State<KabatakuCalculator> {
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();
  String _result = '';

  void _calculate(String operation) {
    final num1 = double.tryParse(_controller1.text);
    final num2 = double.tryParse(_controller2.text);

    if (num1 == null || num2 == null) {
      setState(() {
        _result = 'Input tidak valid';
      });
      return;
    }

    double res;
    switch (operation) {
      case 'kali':
        res = num1 * num2;
        break;
      case 'bagi':
        if (num2 == 0) {
          _result = 'Tidak bisa dibagi nol';
          setState(() {});
          return;
        }
        res = num1 / num2;
        break;
      case 'tambah':
        res = num1 + num2;
        break;
      case 'kurang':
        res = num1 - num2;
        break;
      default:
        res = 0;
    }
    setState(() {
      _result = 'Hasil: $res';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Kalkulator Kabataku')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller1,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Angka pertama'),
            ),
            SizedBox(height: 10),
            TextField(
              controller: _controller2,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Angka kedua'),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => _calculate('kali'),
                  child: Text('×'),
                ),
                ElevatedButton(
                  onPressed: () => _calculate('bagi'),
                  child: Text('÷'),
                ),
                ElevatedButton(
                  onPressed: () => _calculate('tambah'),
                  child: Text('+'),
                ),
                ElevatedButton(
                  onPressed: () => _calculate('kurang'),
                  child: Text('-'),
                ),
              ],
            ),
            SizedBox(height: 30),
            Text(
              _result,
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}