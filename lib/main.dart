import 'package:flutter/material.dart';
import 'package:ebook_app/my_homepage.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {     

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Audio Reading',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // This is the theme of application.
      
        primarySwatch: Colors.blue,
      ),
      home: MyHomePage(),
    );
  }
}
