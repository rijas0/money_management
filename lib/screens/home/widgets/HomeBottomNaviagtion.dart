import 'package:flutter/material.dart';
import 'package:money_mangement/screens/home/home_screen.dart';

class Homebottomnaviagtion extends StatelessWidget {
  const Homebottomnaviagtion({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: HomeScreen.selectedindex,
      builder: (BuildContext context, updatedValue, child) {
        return BottomNavigationBar(
          currentIndex: HomeScreen.selectedindex.value,
        onTap: (newValue) {
           HomeScreen.selectedindex.value =newValue ;
        },
        items: [
        BottomNavigationBarItem(icon: Icon(Icons.home),label:"Home"),
        BottomNavigationBarItem(icon: Icon(Icons.category),label: "Category"),
      ]);
      },
    );
  }
}