import 'package:flutter/material.dart';
import 'package:quizetime/first.dart';
import 'package:quizetime/second.dart';

class ResultPage extends StatelessWidget {
  final int totalquestions;
  final int correctanswer;
  final double percentage;
  final Color correctanswercolor;
  final Color totalquestioncolor;
  const ResultPage({
    super.key,
    required this.correctanswer,
    required this.correctanswercolor,
    required this.percentage,
    required this.totalquestioncolor,
    required this.totalquestions,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 74, 1, 87),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AlertDialog(
            content: Column(
              children: [
                Image(image: AssetImage("assets/C.png")),
                Text(
                  "$percentage% Score",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                    color: percentage < 50 ? Colors.red : Colors.green,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "Quiz Completed successfully..!",
                  style: TextStyle(color: Colors.black, fontSize: 15),
                ),
                SizedBox(height: 15),
                Row(
                  children: [
                    Text(
                      "You attempt ",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      "$totalquestions Questions ",
                      style: TextStyle(
                        color: totalquestioncolor,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      "and ",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      "  from that ",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      "$correctanswer answer ",
                      style: TextStyle(
                        color: correctanswercolor,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      "is correct.",
                      style: TextStyle(
                        color: totalquestioncolor,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 15),
          SizedBox(
            height: 60,
            width: 150,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: percentage < 50 ? Colors.red : Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onPressed: () {
                if (percentage < 50) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => QuizTime()),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => FirstPage()),
                  );
                }
              },
              child: Text(
                percentage < 50 ? "Try again..!" : "Done",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
