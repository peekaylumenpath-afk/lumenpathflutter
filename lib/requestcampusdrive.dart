import 'package:flutter/material.dart';




void main() {
  runApp(Requestcampusdrive());
}

class Requestcampusdrive extends StatelessWidget {
  const Requestcampusdrive({super.key});
  

  @override

  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFF8F9FD),

        // -------- AppBar --------
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          centerTitle: true,
          title: const Text(
            "Request Campus Drive",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        body: Padding(
          padding: const EdgeInsets.all(16),
          child: RequestCampusDrivePage(),
        ),
      ),
    );
  }
}

class RequestCampusDrivePage extends StatefulWidget {
  @override
  _RequestCampusDrivePageState createState() => _RequestCampusDrivePageState();
}

class _RequestCampusDrivePageState extends State<RequestCampusDrivePage> {
  // Request status
  String? requestStatus;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        // -------- Request Card --------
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
                  "Request Campus Drive",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 18),

                _whiteInput(icon: Icons.school, hint: "College ID"),
                const SizedBox(height: 14),
                _whiteInput(icon: Icons.calendar_today, hint: "Date"),
                const SizedBox(height: 14),
                _whiteInput(icon: Icons.access_time, hint: "Time"),
                const SizedBox(height: 14),
                _whiteInput(icon: Icons.description, hint: "Description", maxLines: 4),

                const SizedBox(height: 20),

                // -------- Request Status --------
                Text(
                  "Request Status",
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _statusButton("Accept", Colors.green),
                    const SizedBox(width: 16),
                    _statusButton("Reject", Colors.red),
                  ],
                ),

                const SizedBox(height: 20),

                // Submit Button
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
                    onPressed: () {
                      if (requestStatus != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Request $requestStatus"),
                          ),
                        );
                      }
                    },
                    child: const Text(
                      "Submit Request",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

      ],
    );
  }

  // -------- White Input Field --------
  Widget _whiteInput({required IconData icon, required String hint, int maxLines = 1}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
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

  // -------- Status Button --------
  Widget _statusButton(String text, Color color) {
    bool isSelected = requestStatus == text;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            requestStatus = text;
          });
        },
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? color : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: color, width: 2),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              color: isSelected ? Colors.white : color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

