import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quizetime/second.dart';

class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 74, 1, 87),
      body: Center(
        child: Column(mainAxisAlignment: 
        MainAxisAlignment.center,
          children: [
            Image(image: AssetImage("assets/B.png")),
            
            SizedBox(height: 53,width: 158,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => QuizTime()),
                  );
                },
                style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  backgroundColor: const Color.fromARGB(255, 126, 31, 142),
                ),
                child: Text(
                  "Start Quiz",
                  style: GoogleFonts.kanit(fontSize: 20,
                    color: const Color.fromARGB(255, 255, 255, 255),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
