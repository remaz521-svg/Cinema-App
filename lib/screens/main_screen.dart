import 'package:flutter/material.dart';
import 'package:moive_app/screens/explore_screen.dart';
import 'package:moive_app/screens/home_screen.dart';
import 'package:moive_app/screens/person_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;
  List Screens = [HomeScreen(), ExploreScreen(), PersonScreen()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                color: Colors.deepPurpleAccent,
                borderRadius: BorderRadius.circular(60),
                border: Border.all(color: Colors.deepPurple, width: 3),
              ),
              child: Icon(
                Icons.local_movies_outlined,
                color: Colors.deepPurple[900],
                size: 30,
              ),
            ),
            SizedBox(width: 10),
            Text(
              "سينما",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications_active, size: 30),
          ),
          SizedBox(width: 10),
        ],
      ),
      body: Screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.deepPurple,
        currentIndex: currentIndex,
        selectedFontSize: 18,
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),

        items: [
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {
                setState(() {
                  currentIndex = 0;
                });
              },
              icon: Icon(Icons.home, size: 30),
            ),
            label: "الصفحة الرئسيه",
          ),
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {
                setState(() {
                  currentIndex = 1;
                });
              },
              icon: Icon(Icons.explore, size: 30),
            ),
            label: "استكشف",
          ),
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {
                setState(() {
                  currentIndex = 2;
                });
              },
              icon: Icon(Icons.person, size: 30),
            ),
            label: "الحساب",
          ),
        ],
      ),
    );
  }
}
