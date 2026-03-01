import 'package:flutter/material.dart';

class calendar extends StatelessWidget {
  const calendar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
                
        title: Text('Favorites'),
      ),
      
      body: Center(        
        child: 
        Column(children: [        
        Text('this is Favorites'),
        Container(height: 100),
        Center(
          child: ElevatedButton(onPressed: (){
            Navigator.pop(context);
          }, child: Text('back')),
        ),
        
        ],
        )
      ),
    );
  }
}




class Favorates extends StatelessWidget {
  
  const Favorates({super.key});

  Future<void> _chooseDateTime(BuildContext context) async {
    final _datePicker = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2010), 
      lastDate: DateTime(2039),
      cancelText: 'Отмена',
      confirmText: 'выбрать дату',
      helpText: 'выберете дату'
    
    );
    print(_datePicker);

  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text('rfr'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: (){
          _chooseDateTime(context);
        }, child: Text('tap me')),
      ),
    );
  }
}