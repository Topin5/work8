import 'package:flutter/material.dart';
import 'package:lesson6/ui/favorites/Favorates.dart';
import 'package:lesson6/ui/folder/folders.dart';
import 'package:lesson6/ui/main/mainView.dart';
import 'package:lesson6/ui/profile/ProfileView.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:lesson6/ui/safe/safe.dart';
void main() {
  runApp(MaterialApp(home: 
    MainApp()));

}

class MainApp extends StatelessWidget {

  const MainApp({super.key});


  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      theme: ThemeData.dark(),
      home: ContentView(
        
      ),
    );
  }
}


class ContentView extends StatefulWidget {
  const ContentView({super.key});
  

  @override
  State<ContentView> createState() => _ContentViewState();
}

class _ContentViewState extends State<ContentView> {

  int currentIndex = 0;
  GlobalKey<ScaffoldState> _saffoldKey = GlobalKey();

  List<Widget> get views => [
    Mainview(selectedDay: _selectedDay),
    calendar(),
    Profileview()
  ];

  DateTime? _selectedDay;

  void _updateSelectedDay(DateTime day){
    setState(() {
      _selectedDay = day;
    });
  }

Future<void> _chooseDateTime(BuildContext context) async {
    final _datePicker = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1999), 
      lastDate: DateTime(2039),
      cancelText: 'Отмена',
      confirmText: 'выбрать дату',
      helpText: 'выберете дату'
    
    );
    if(_datePicker != null) {
      _updateSelectedDay(_datePicker);
    }

  }

  @override
  Widget build(BuildContext context) {
    final views = [
    Mainview(selectedDay: _selectedDay),
    Favorates(),
    Profileview()
    ];

    return Scaffold(   
      key: _saffoldKey,
      body: IndexedStack(
        index: currentIndex,
        children: views,
      ),
      appBar: AppBar(
        leading: IconButton(onPressed: (){
           _saffoldKey.currentState?.openDrawer();
        }, icon: Icon(Icons.settings),
        ),
      ),
      bottomNavigationBar: Container(
        margin: EdgeInsets.only(bottom: 40, left: 20, right: 40),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
        ),

        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 8),
            child: GNav(
              rippleColor: Colors.red,
              hoverColor: Colors.red,
              gap: 8,
              activeColor: Colors.black,
              iconSize: 24,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              duration: Duration(milliseconds: 500),
              tabBackgroundColor: Colors.grey[100]!,
              color: Colors.black,   
              tabs: [
                GButton(
                  icon: Icons.home,
                  text: 'Home',
                 
                ),
                GButton(
                  icon: Icons.favorite,
                  text: 'Likes',
                 
                ),
                GButton(
                  icon: Icons.man,
                  text: 'Profile',
                  
                ),
            ],
            selectedIndex: currentIndex,
            onTabChange: (index) {
              setState(() {
                currentIndex = index;
              });
            }
          ),
        ),
    ),
  ),
      drawer: openDrawer(),
  );
  }

  Widget openDrawer(){
    return Drawer(
      child: Column(
        children: [
        UserAccountsDrawerHeader(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNEo--QX1GJhFBeYJzoKwV4wJhyDYgedARMQ&s'),
              fit: BoxFit.cover)
          ),
          currentAccountPicture: CircleAvatar(
            backgroundImage: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTwI42C_7pao9IGaYDah_R6mpwvVWJN099sGw&s'),
          ),
          accountName: Text('Rus Bro'),
          accountEmail: Text('rusbro'),
        ),
        Expanded(
          child: ListView(
            children: [
              ListTile(
                trailing: Icon(Icons.arrow_right),
                leading: Icon(Icons.calendar_month),
                title: Text('Календарь'),
                onTap: (){
                  Navigator.pop(context);
                  _chooseDateTime(context);
                },

              ),
              Divider(),
              ListTile(
                trailing: Icon(Icons.arrow_right),
                leading: Icon(Icons.person),
                title: Text('Профиль'),
                onTap: (){
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (builder) => Profileview()));
                },
              ),
              Divider(),
              ListTile(
                trailing: Icon(Icons.arrow_right),
                leading: Icon(Icons.settings),
                title: Text('Настройки'),
                onTap: (){
                  Navigator.pop(context); 
                  Navigator.push(context, MaterialPageRoute(builder: (builder) => Favorates()));  
                },
              ),
              Divider(),
              ListTile(
                trailing: Icon(Icons.arrow_right),
                leading: Icon(Icons.safety_check),
                title: Text('Конфидециальность'),
                onTap: (){
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (builder) => SafeMe()));
                },
              ),
              Divider(),
              ListTile(
                trailing: Switch(value: false, onChanged: (chan){},),
                leading: Icon(Icons.folder),
                title: Text('Папки'),
                onTap: (){
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (builder) => Folders()));
                },
              ),
            ],
          ))
        ],
      ),
    );
  }
}