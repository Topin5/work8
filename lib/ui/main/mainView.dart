import 'package:flutter/material.dart';

class Mainview extends StatelessWidget {
  final DateTime? selectedDay;
  const Mainview({super.key, this.selectedDay});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Center(
      child: Text(
        selectedDay != null ? 'Выбрана дата: ${selectedDay}' : '',
        style: TextStyle(fontSize: 24),
      ),
    ),
    
    );
  }
}
