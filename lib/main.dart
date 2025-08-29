import 'package:flutter/material.dart';
import 'package:layout2/products.dart';
import 'budget.dart';
import 'cad.dart';
import 'menu.dart';
import 'spending.dart';
import 'income.dart';
void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        extendBodyBehindAppBar: true,
        backgroundColor: const Color(0xFFF3F6FF),
        appBar: const Menu(),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // main body
              Container(
                width: double.infinity,
                height: 400,
                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 115, 188, 219),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(15),
                    bottomRight: Radius.circular(15),
                  ),
                ),
                child: Column(children: const [Budget(), Income(), Spending()]),
              ),
              const Cad(),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: const [
                  Padding(
                    padding: EdgeInsets.only(right: 20, top: 10),
                    child: Text(
                      'Ver todo',
                      style: TextStyle(
                        color: Color.fromARGB(255, 0, 0, 0),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              const Products(),
              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}