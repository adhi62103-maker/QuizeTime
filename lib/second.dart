import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quizetime/question_answers.dart';
import 'package:quizetime/resultpage.dart';

class QuizTime extends StatefulWidget {
  const QuizTime({super.key});

  @override
  State<QuizTime> createState() => _QuizeTimeState();
}

class _QuizeTimeState extends State<QuizTime> {
  late PageController controller;
  late List<String?> userAnswer;

  @override
  void initState() {
    super.initState();
    controller = PageController();
    userAnswer = List.filled(queanswer.length, null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 74, 1, 87),
      body: PageView.builder(
        itemCount: queanswer.length,
        controller: controller,
        itemBuilder: (context, index) {
          return quiz(index);
        },
      ),
    );
  }

  Widget quiz(int index) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            queanswer[index]['question'],
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 25,
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: queanswer[index]["options"].length,
            itemBuilder: (context, oindex) {
              final option = queanswer[index]["options"][oindex];
              return GestureDetector(
                onTap: () {
                  setState(() {
                    userAnswer[index] = option;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 15),

                  child: Container(
                    height: 80,
                    width: 350,
                    decoration: BoxDecoration(
                      color: containercolr(option, index),
                      borderRadius: BorderRadius.circular(30),
                      border: BoxBorder.all(color: Colors.white, width: 2.5),
                    ),
                    child: Center(
                      child: Text(
                        queanswer[index]["options"][oindex],
                        style: GoogleFonts.anekLatin(
                          color: Colors.white,
                          fontSize: 25,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(
                height: 60,
                width: 150,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onPressed: () {
                    if (index < queanswer.length - 1) {
                      controller.nextPage(
                        duration: Duration(seconds: 1),
                        curve: Easing.legacy,
                      );
                    } else {
                      showResult();
                    }
                  },
                  child: Text(
                    index < queanswer.length - 1 ? "Next" : "submit",
                    style: const TextStyle(
                      fontSize: 15,
                      color: Color.fromARGB(255, 74, 1, 87),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color containercolr(String option, int index) {
    if (userAnswer[index] != null) {
      if (queanswer[index]["answer"] == option) {
        return Colors.green;
      } else if (userAnswer[index] == option) {
        return Colors.red;
      } else {
        return Colors.transparent;
      }
    }
    return Colors.transparent;
  }

  void showResult() {
    int correctAnswer = 0;
    int totalquestion = queanswer.length;
    for (int i = 0; i < queanswer.length; i++) {
      if (userAnswer[i] == queanswer[i]['answer']) {
        correctAnswer++;
      }
    }
    double percentage = (correctAnswer / totalquestion) * 100;
    Color totalquestioncolor = Colors.red;
    Color correctanswercolor = Colors.green;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultPage(
          correctanswer: correctAnswer,
          correctanswercolor: correctanswercolor,
          percentage: percentage,
          totalquestioncolor: totalquestioncolor,
          totalquestions: totalquestion,
        ),
      ),
    );
  }
}
