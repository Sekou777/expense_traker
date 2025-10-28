import 'package:flutter/material.dart';

class Data extends StatefulWidget {
  const Data({super.key});
  @override
  State<Data> createState() {
    return _DataState();
  }
}

class _DataState extends State<Data> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Text(
        "hello World !!!"),
      );
  }
}
