import 'package:flutter/material.dart';

class SafeMe extends StatelessWidget {
  const SafeMe({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text('конфидециально'),
      ),
      body: Column(
        children: [
          Text('GG'),
        ],
      ),
    );
  }
}