import 'package:flutter/material.dart';
import 'package:habit_tracker/start_screen.dart';

class HabitTrack extends StatefulWidget {
  const HabitTrack({super.key});

  @override
  State<HabitTrack> createState() {
    return _HabitTrackState();
  }
}

class _HabitTrackState extends State<HabitTrack> {
  var activeScreen = "start-screen";
  void switchScreen() {
    setState(() {
      activeScreen = "habits-screen";
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screenWidget = StartScreen(onSwitchScreen: switchScreen);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color.fromARGB(255, 218, 248, 184),
                const Color.fromARGB(248, 218, 223, 213),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: screenWidget,
        ),
      ),
    );
  }
}
