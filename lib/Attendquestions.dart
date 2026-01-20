import 'package:flutter/material.dart';


void main() {
  runApp(Attendquestions());
}

class Attendquestions extends StatelessWidget {
  const Attendquestions({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 75, 107, 220),

        // -------- AppBar --------
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          centerTitle: true,
          title: const Text(
            "Attend Questions",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        body: Padding(
          padding: const EdgeInsets.all(16),
          child: AttendQuestionPage(),
        ),
      ),
    );
  }
}

class AttendQuestionPage extends StatefulWidget {
  
  @override
  _AttendQuestionPageState createState() => _AttendQuestionPageState();
}

class _AttendQuestionPageState extends State<AttendQuestionPage> {
  // Selected option
  String? selectedOption;

  // Sample MCQ
  final String questionText = "what does sql stands for?";
  final Map<String, String> options = {
    "A": "search and query language",
    "B": "simple and query language",
    "C": "structured and query language",
    "D": "structured query language",
  };

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        // -------- Question Card --------
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              colors: [Color.fromARGB(255, 168, 193, 245), Color.fromARGB(255, 124, 123, 125)],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 22,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Question",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  questionText,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 24),

        // -------- Options --------
        Expanded(
          child: ListView(
            children: options.keys.map((key) {
              return _optionCard(
                optionKey: key,
                optionText: options[key]!,
              );
            }).toList(),
          ),
        ),

        const SizedBox(height: 16),

        // -------- Submit Button --------
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            onPressed: () {
              if (selectedOption != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("You selected option $selectedOption"),
                  ),
                );
              }
            },
            child: const Text(
              "Submit Answer",
              style: TextStyle(fontSize: 16),
            ),
          ),
        ),
      ],
    );
  }

  // -------- Option Card Widget --------
  Widget _optionCard({required String optionKey, required String optionText}) {
    bool isSelected = selectedOption == optionKey;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedOption = optionKey;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: isSelected ? Colors.indigo.shade100 : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 12,
              offset: Offset(0, 6),
            ),
          ],
          border: Border.all(
            color: isSelected ? Colors.indigo : Colors.transparent,
            width: 2,
          ),
        ),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor:
                isSelected ? Colors.indigo : Colors.grey.shade200,
            child: Text(
              optionKey,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          title: Text(optionText),
        ),
      ),
    );
  }
}
