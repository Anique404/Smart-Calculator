import 'package:calculator_ui/components/mybutton.dart';
import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  var userInput = '';
  var answer = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.black,

        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Padding(
              padding: EdgeInsets.only(bottom: 60),
              child: Column(
                children: [
                  Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 300),
                        child: Text(
                          userInput,
                          style: TextStyle(fontSize: 40, color: Colors.white),
                        ),
                      ),
                      SizedBox(height: 10),
                      Padding(
                        padding: EdgeInsets.only(left: 300, bottom: 100),
                        child: Text(
                          answer,
                          style: TextStyle(fontSize: 50, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Mybutton(
                        title: 'AC',
                        onpressed: () {
                          userInput = '';
                          answer = '';
                          setState(() {});
                        },
                      ),
                      Mybutton(
                        title: '+/-',
                        onpressed: () {
                          userInput += '+/-';
                          setState(() {});
                        },
                      ),
                      Mybutton(
                        title: '%',
                        onpressed: () {
                          userInput += '%';
                          setState(() {});
                        },
                      ),
                      Mybutton(
                        title: '÷',
                        color: Color(0xFFFF9800),
                        onpressed: () {
                          userInput += '÷';
                          setState(() {});
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Mybutton(
                        title: '7',
                        onpressed: () {
                          userInput += '7';
                          setState(() {});
                        },
                      ),
                      Mybutton(
                        title: '8',
                        onpressed: () {
                          userInput += '8';
                          setState(() {});
                        },
                      ),
                      Mybutton(
                        title: '9',
                        onpressed: () {
                          userInput += '9';
                          setState(() {});
                        },
                      ),
                      Mybutton(
                        title: '×',
                        color: Color(0xFFFF9800),
                        onpressed: () {
                          userInput += '*';
                          setState(() {});
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Mybutton(
                        title: '4',
                        onpressed: () {
                          userInput += '4';
                          setState(() {});
                        },
                      ),
                      Mybutton(
                        title: '5',
                        onpressed: () {
                          userInput += '5';
                          setState(() {});
                        },
                      ),
                      Mybutton(
                        title: '6',
                        onpressed: () {
                          userInput += '6';
                          setState(() {});
                        },
                      ),
                      Mybutton(
                        title: '-',
                        color: Color(0xFFFF9800),
                        onpressed: () {
                          userInput += '-';
                          setState(() {});
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Mybutton(
                        title: '1',
                        onpressed: () {
                          userInput += '1';
                          setState(() {});
                        },
                      ),
                      Mybutton(
                        title: '2',
                        onpressed: () {
                          userInput += '2';
                          setState(() {});
                        },
                      ),
                      Mybutton(
                        title: '3',
                        onpressed: () {
                          userInput += '3';
                          setState(() {});
                        },
                      ),
                      Mybutton(
                        title: '+',
                        color: Color(0xFFFF9800),
                        onpressed: () {
                          userInput += '+';
                          setState(() {});
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Mybutton(
                        title: '0',
                        onpressed: () {
                          userInput += '0';
                          setState(() {});
                        },
                      ),
                      Mybutton(
                        title: '.',
                        onpressed: () {
                          userInput += '.';
                          setState(() {});
                        },
                      ),
                      Mybutton(
                        title: 'DEL',
                        onpressed: () {
                          if (userInput.isNotEmpty) {
                            userInput = userInput.substring(
                              0,
                              userInput.length - 1,
                            );
                            setState(() {});
                          }
                        },
                      ),
                      Mybutton(
                        title: '=',
                        color: Color(0xFFFF9800),
                        onpressed: () {
                          equalPressed();
                          setState(() {});
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void equalPressed() {
    String finalUserInput = userInput.replaceAll('×', '*');
    // Use a package like 'math_expressions' to evaluate the expression
    // For example:
    Parser p = Parser();
    Expression exp = p.parse(finalUserInput);
    ContextModel cm = ContextModel();
    double eval = exp.evaluate(EvaluationType.REAL, cm);
    answer = eval.toString();
  }
}
