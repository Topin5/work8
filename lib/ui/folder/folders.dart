import 'package:flutter/material.dart';

class Folders extends StatelessWidget {
  const Folders({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text('Папки'),
      ),
      body: Column(
        
        mainAxisAlignment: MainAxisAlignment.start,
       
        children: [
          Center(
            child: Column(children: [
              Text('фото'),
              Text('аудио'),
              Text('сообщение'),
            ],)
         
          ),
        ],
      ),
    );
  }
}