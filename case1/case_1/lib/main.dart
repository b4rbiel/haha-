import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  Widget build(BuildContext BuildContext) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, //Menghapus Debug pada layar
      home: Scaffold(
        appBar: AppBar(
          title: Text("eyyoo"),
          backgroundColor: Color.fromARGB(255, 9, 255, 0),
          //AppBar
        ),
        body: Center(
          child: Text(
            "haloo saya raja uhuy, sedang belajar coding di PPKD   JAKUT,",
            textAlign: TextAlign.center,
            style: TextStyle(
              backgroundColor: Colors.amberAccent,
              color: Colors.amberAccent,
              fontSize: 30,
            ),
          ),
        ),
      ),
    );
  }
}