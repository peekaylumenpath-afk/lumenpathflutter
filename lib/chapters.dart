import 'package:flutter/material.dart';



class Domainnotespage extends StatelessWidget {

  const Domainnotespage({super.key,});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0F2027),
              Color(0xFF203A43),
              Color(0xFF2C5364),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Header
                Text(
                  " Notes",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  "Select a chapter to start learning",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 25),

                /// Chapters List
                Expanded(
                  child: ListView(
                    children: [
                      chapterCard(
                        title: "Variables",
                        description:
                            "Learn how to store and manage data using variables.",
                        onTap: () {
                          Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const
                          Domainnotespage(),
                            
                          ),
                        );
                        },
                      ),
                      chapterCard(
                        title: "Strings",
                        description:
                            "Understand text handling, string methods and formatting.",
                        onTap: () {},
                      ),
                      chapterCard(
                        title: "Data Types",
                        description:
                            "Explore integers, floats, lists, tuples and dictionaries.",
                        onTap: () {},
                      ),
                      chapterCard(
                        title: "Conditional Statements",
                        description:
                            "Learn if, else and elif for decision making.",
                        onTap: () {},
                      ),
                      chapterCard(
                        title: "Loops",
                        description:
                            "Master for and while loops for repeated tasks.",
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Chapter Card Widget
  Widget chapterCard({
    required String title,
    required String description,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 18),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: Colors.white.withOpacity(0.2),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 14,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

  