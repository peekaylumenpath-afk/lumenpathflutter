import 'package:flutter/material.dart';



class NotesPage extends StatelessWidget {
  const NotesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Variables"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Notes description
            const Text(
              "Variables are used to store data values in a program.\n\n"
              "In Dart, variables can be declared using:\n"
              "• var\n"
              "• final\n"
              "• const\n\n"
              "Example:\n"
              "var name = 'Flutter';\n"
              "int age = 20;",
              style: TextStyle(
                fontSize: 16,
                height: 1.6,
              ),
            ),

            const Spacer(),

            // Attend button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Attend action later
                },
                child: const Text("Attend"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}