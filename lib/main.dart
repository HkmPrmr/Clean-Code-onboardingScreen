import 'package:flutter/material.dart';
import 'package:pageviewoverview/pages/corepage.dart';

main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CorePage(),
    );
  }
}