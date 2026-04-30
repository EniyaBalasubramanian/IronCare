import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';

class DoctorScreen extends StatefulWidget {
  const DoctorScreen({super.key});

  @override
  _DoctorScreenState createState() => _DoctorScreenState();
}

class _DoctorScreenState extends State<DoctorScreen> {

  String medicine = "";
  String dosage = "";
  String time = "";
  bool visited = false;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      medicine = prefs.getString('medicine') ?? "";
      dosage = prefs.getString('dosage') ?? "";
      time = prefs.getString('time') ?? "";
      visited = prefs.getBool('doctorVisited') ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: Column(
        children: [

          // 🔴 HEADER
          Container(
            padding: EdgeInsets.fromLTRB(20, 50, 20, 25),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(30),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Doctor Details",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold)),
                Text("Your prescription info",
                    style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: visited && medicine.isNotEmpty
                  ? Column(
                      children: [

                        // 💊 MEDICINE CARD
                        infoCard("Medicine", medicine),

                        infoCard("Dosage", dosage),

                        infoCard("Time", time),

                        SizedBox(height: 20),

                        Container(
                          padding: EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.check_circle, color: Colors.green),
                              SizedBox(width: 10),
                              Text("Doctor consultation completed"),
                            ],
                          ),
                        )
                      ],
                    )
                  : Center(
                      child: Text(
                        "No doctor consultation data available",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
            ),
          )
        ],
      ),
    );
  }

  Widget infoCard(String title, String value) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title),
          SizedBox(height: 5),
          Text(value,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16)),
        ],
      ),
    );
  }
}