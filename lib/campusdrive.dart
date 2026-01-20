import 'package:flutter/material.dart';



void main() {
  runApp(Campusdrive());
}

class Campusdrive extends StatelessWidget {
  const Campusdrive({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 15, 16, 20),

        // -------- AppBar --------
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          centerTitle: true,
          title: const Text(
            "Campus Drive",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [

              // -------- Campus Drive Card --------
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(26),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF43CEA2), Color(0xFF185A9D)],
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
                        "New Campus Drive",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 18),

                      // College ID
                      _whiteInput(
                        icon: Icons.school,
                        hint: "College ID",
                      ),

                      const SizedBox(height: 14),

                      // Date
                      _whiteInput(
                        icon: Icons.calendar_today,
                        hint: "Date",
                      ),

                      const SizedBox(height: 14),

                      // Time
                      _whiteInput(
                        icon: Icons.access_time,
                        hint: "Time",
                      ),

                      const SizedBox(height: 14),

                      // Description
                      _whiteInput(
                        icon: Icons.description,
                        hint: "Drive Description",
                        maxLines: 4,
                      ),

                      const SizedBox(height: 20),

                      // Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                          onPressed: () {},
                          child: const Text(
                            "Publish Drive",
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // -------- Previous Campus Drives --------
              Align(
                alignment: Alignment.centerLeft,
                child: const Text(
                  "Upcoming Campus Drives",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              Expanded(
                child: ListView(
                  children: [

                    _campusDriveCard(
                      collegeId: "COL-102",
                      date: "15 Feb 2026",
                      time: "10:00 AM",
                      desc: "Software Engineer Hiring",
                    ),

                    _campusDriveCard(
                      collegeId: "COL-208",
                      date: "20 Feb 2026",
                      time: "11:30 AM",
                      desc: "Data Analyst Recruitment",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // -------- White Input Field --------
  Widget _whiteInput({
    required IconData icon,
    required String hint,
    int maxLines = 1,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 29, 16, 16),
        borderRadius: BorderRadius.circular(18),
      ),
      child: TextField(
        maxLines: maxLines,
        decoration: InputDecoration(
          prefixIcon: Icon(icon),
          hintText: hint,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(16),
        ),
      ),
    );
  }

  // -------- Campus Drive Card --------
  Widget _campusDriveCard({
    required String collegeId,
    required String date,
    required String time,
    required String desc,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 14,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color.fromARGB(255, 2, 9, 15),
          child: Icon(Icons.school, color: Colors.blue),
        ),
        title: Text(
          collegeId,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text("$date • $time\n$desc"),
        isThreeLine: true,
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}