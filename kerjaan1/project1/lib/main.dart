import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('My World'),
          backgroundColor: Color.fromARGB(255, 0, 55, 255),
        ),
          body: Center(
          child: Text('Hello World',
          textAlign: TextAlign.center,
          style: TextStyle(
          backgroundColor: Color.fromARGB(255, 0, 255, 34),
          color: Color.fromARGB(255, 255, 0, 0),
          fontSize: 100,
          
          )
          )
        ),
      ),
    );
  }

}