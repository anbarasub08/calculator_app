import 'package:flutter/material.dart';

void main() {
  runApp(Calculator());
}

class Calculator extends StatefulWidget {
  @override
  State<Calculator> createState() => CalculatorApp();
}

class CalculatorApp extends State<Calculator> {

  String inputValue = "";
  String calculatedValue = "";
  String operator = "";

  double size = 0;

  Widget calcButton(String text, Color color) {
    return InkWell(
      onTap: () {
        setState(() {

          if (text == "CLEAR") {
            inputValue = "";
            calculatedValue = "";
            operator = "";
          }

          else if (text == "+" ||
              text == "-" ||
              text == "*" ||
              text == "/") {

            if (inputValue.isNotEmpty) {
              calculatedValue = inputValue;
              inputValue = "";
              operator = text;
            }
          }

          else if (text == "=") {

            if (calculatedValue.isNotEmpty &&
                inputValue.isNotEmpty &&
                operator.isNotEmpty) {

              double a = double.parse(calculatedValue);
              double b = double.parse(inputValue);

              double result = 0;

              if (operator == "+") {
                result = a + b;
              }
              else if (operator == "-") {
                result = a - b;
              }
              else if (operator == "*") {
                result = a * b;
              }
              else if (operator == "/") {
                if (b == 0) {
                  inputValue = "Cannot divide by zero";
                  calculatedValue = "";
                  operator = "";
                  return;
                }
                result = a / b;
              }

              inputValue = result.toString();
              calculatedValue = "";
              operator = "";
            }
          }

          else {
            inputValue = inputValue + text;
          }

        });
      },

      child: Container(
        height: 60,
        width: size / 5,
        margin: EdgeInsets.all(5),
        alignment: Alignment.center,

        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(100),
        ),

        child: Text(
          text,
          style: TextStyle(
            color: Colors.white,
            fontSize: 25,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    size = MediaQuery.of(context).size.width;

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: Scaffold(
        backgroundColor: Colors.black,

        body: Column(
          children: [

            Expanded(
              child: Container(
                alignment: Alignment.bottomRight,
                padding: EdgeInsets.all(20),

               child: Column(
  mainAxisAlignment: MainAxisAlignment.end,
  crossAxisAlignment: CrossAxisAlignment.end,
  children: [
    Text(
      "$calculatedValue $operator",
      style: TextStyle(
        color: Colors.grey,
        fontSize: 25,
      ),
    ),

    Text(
      inputValue.isEmpty ? "0" : inputValue,
      style: TextStyle(
        color: Colors.white,
        fontSize: 65,
      ),
    ),
  ],
),
              ),
            ),

            // First row

            Column(
              children: [

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    calcButton("7", Colors.grey),
                    calcButton("8", Colors.grey),
                    calcButton("9", Colors.grey),
                    calcButton("/", Colors.orange),
                  ],
                ),

                // Second row

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    calcButton("4", Colors.grey),
                    calcButton("5", Colors.grey),
                    calcButton("6", Colors.grey),
                    calcButton("*", Colors.orange),
                  ],
                ),

                // Third row

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    calcButton("1", Colors.grey),
                    calcButton("2", Colors.grey),
                    calcButton("3", Colors.grey),
                    calcButton("-", Colors.orange),
                  ],
                ),

                // Fourth row

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    calcButton("0", Colors.grey),
                    calcButton(".", Colors.grey),
                    calcButton("=", Colors.orange),
                    calcButton("+", Colors.orange),
                  ],
                ),

                // Clear button

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    calcButton("CLEAR", Colors.grey),
                  ],
                ),

              ],
            ),

            SizedBox(height: 20),

          ],
        ),
      ),
    );
  }
}