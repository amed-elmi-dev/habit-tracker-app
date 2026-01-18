import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key, required this.onSwitchScreen});
  final void Function() onSwitchScreen;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        // spacing: 12,
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/habit_illustrator.png',
            width: 250,
            // height: 300,
          ),
          const SizedBox(height: 10),
          Text(
            "Track your habits daily 🎉",
            style: GoogleFonts.poppins(fontSize: 18, color: Colors.black),
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: onSwitchScreen,
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
                side: BorderSide(
                  color: const Color.fromARGB(255, 86, 241, 109),
                ),
              ),
              backgroundColor: const Color.fromARGB(255, 86, 241, 109),
            ),

            child: Text(
              "Start Tracking",
              style: GoogleFonts.poppins(
                fontSize: 16,
                color: const Color.fromARGB(255, 0, 0, 0),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
