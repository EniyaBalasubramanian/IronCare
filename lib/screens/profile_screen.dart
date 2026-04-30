import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  int ferritin = 0;
  int age = 0;
  int symptomsCount = 0;
  int medicineCount = 0;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      ferritin = prefs.getInt('ferritin') ?? 0;
      age = prefs.getInt('age') ?? 0;

      List<String>? symptoms = prefs.getStringList('symptoms');
      symptomsCount = symptoms?.length ?? 0;

      String? medicine = prefs.getString('medicine');
      medicineCount = medicine != null && medicine.isNotEmpty ? 1 : 0;
    });
  }

  String getStatus() {
    if (ferritin < 10) return "Severe";
    if (ferritin < 30) return "Moderate";
    return "Normal";
  }

  void resetData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    setState(() {
      ferritin = 0;
      age = 0;
      symptomsCount = 0;
      medicineCount = 0;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("All data reset successfully")),
    );
  }

  Widget infoCard(IconData icon, String title, String value) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary),
          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title),
              Text(value,
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16)),
            ],
          )
        ],
      ),
    );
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
              children: [
                Icon(Icons.person, size: 50, color: Colors.white),
                SizedBox(height: 10),
                Text("Your Profile",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold)),
                Text("Recovery Day 1",
                    style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [

                  infoCard(Icons.water_drop,
                      "Ferritin Level",
                      "$ferritin ng/mL - ${getStatus()}"),

                  infoCard(Icons.cake,
                      "Age",
                      "$age years"),

                  infoCard(Icons.monitor_heart,
                      "Symptoms Logged",
                      "$symptomsCount symptoms"),

                  infoCard(Icons.medication,
                      "Medicines",
                      "$medicineCount prescriptions"),

                  Spacer(),

                  // 🔥 RESET BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: resetData,
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.red),
                        padding: EdgeInsets.all(15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                      child: Text("Reset All Data",
                          style: TextStyle(color: Colors.red)),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}