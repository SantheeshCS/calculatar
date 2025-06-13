import 'package:flutter/material.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatefulWidget {
  
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
          
  double size = 0;

  String inputValue = "";

  String result = "";

  String opr = "";
  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size.width / 5;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Calculator",
      home: Scaffold(
        appBar: AppBar(
          title: Text("Calculator"),
          backgroundColor: Colors.green,
          centerTitle: true,
        ),
        backgroundColor: Colors.black,
        body: Column(
          children: [
            Container(
              margin: EdgeInsets.all(50),
              child: Text(
                inputValue,
                style: TextStyle(color: Colors.white, fontSize: 90),
              ),
            ),
            Column(
              children: [
                Row(
                  children: [
                    _calculatorButton("AC", Colors.white38),
                    _calculatorButton("x²", Colors.green),
                    _calculatorButton("x³", Colors.green),
                    _calculatorButton("÷", Colors.green),
                  ],
                ),
                Row(
                  children: [
                    _calculatorButton("7", Colors.white12),
                    _calculatorButton("8", Colors.white12),
                    _calculatorButton("9", Colors.white12),
                    _calculatorButton("*", Colors.green),
                  ],
                ),
                Row(
                  children: [
                    _calculatorButton("4", Colors.white12),
                    _calculatorButton("5", Colors.white12),
                    _calculatorButton("6", Colors.white12),
                    _calculatorButton("-", Colors.green),
                  ],
                ),
                Row(
                  children: [
                    _calculatorButton("1", Colors.white12),
                    _calculatorButton("2", Colors.white12),
                    _calculatorButton("3", Colors.white12),
                    _calculatorButton("+", Colors.green),
                  ],
                ),
                Row(
                  children: [
                    _calculatorButton("0", Colors.white12),
                    _calculatorButton(".", Colors.white12),
                    _calculatorButton("=", Colors.green),
                    _calculatorButton("%", Colors.green),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _calculatorButton(String text, Color bgcolor) {
    return InkWell(
      onTap: () {
        if (text == "AC") {
          setState(() {
            inputValue = "";
            result = "";
            opr = "";
          });
        } else if (text == "+" ||
            text == "-" ||
            text == "*" ||
            text == "÷" ||
            text == "%") {
          setState(() {
            result = inputValue;
            inputValue = "";
            opr = text;
          });
        } else if (text == "x²") {
          setState(() {
            int val = int.parse(inputValue);
            inputValue = (val * val).toString();
          });
        } else if (text == "x³") {
          setState(() {
            int val = int.parse(inputValue);
            inputValue = (val * val * val).toString();
          });
        } else if (text == "=") {
          setState(() {
            int val = int.parse(inputValue);
            int res = int.parse(result);

            if (opr == "+") {
              inputValue = (val + res).toString();
            } else if (opr == "-") {
              inputValue = (res - val).toString();
            } else if (opr == "*") {
              inputValue = (val * res).toString();
            } else if (opr == "÷") {
              inputValue = (res / val).toString();
            } else if (opr == "%") {
              inputValue = (res % val).toString();
            }
          });
        } else {
          setState(() {
            inputValue += text;
          });
        }
      },
      child: Container(
        margin: EdgeInsets.all(9.8),
        decoration: BoxDecoration(
          color: bgcolor,
          borderRadius: BorderRadius.circular(100),
        ),
        height: size,
        width: size,
        alignment: Alignment.center,
        child: Text(text, style: TextStyle(color: Colors.white, fontSize: 35)),
      ),
    );
  }
}
