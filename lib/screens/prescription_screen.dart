/*import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home_screen.dart';

class PrescriptionScreen extends StatefulWidget {
  @override
  _PrescriptionScreenState createState() => _PrescriptionScreenState();
}

class _PrescriptionScreenState extends State<PrescriptionScreen> {

  final TextEditingController medicineController = TextEditingController();

  void savePrescription() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('medicine', medicineController.text);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Prescription")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: medicineController,
              decoration: InputDecoration(
                hintText: "Enter medicine name",
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: savePrescription,
              child: Text("Save Prescription"),
            )
          ],
        ),
      ),
    );
  }
}*/

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';

class PrescriptionScreen extends StatefulWidget {
  const PrescriptionScreen({super.key});

  @override
  _PrescriptionScreenState createState() => _PrescriptionScreenState();
}

class _PrescriptionScreenState extends State<PrescriptionScreen> {

  final TextEditingController medicineController = TextEditingController();
  final TextEditingController dosageController = TextEditingController();
  TimeOfDay? selectedTime;

  @override
  void dispose() {
    medicineController.dispose();
    dosageController.dispose();
    super.dispose();
  }

  // ⏰ PICK TIME
  Future<void> pickTime() async {
    TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time != null) {
      setState(() {
        selectedTime = time;
      });
    }
  }

  // 💾 SAVE DATA
  void savePrescription() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('medicine', medicineController.text);
    await prefs.setString('dosage', dosageController.text);
    await prefs.setString(
        'time', selectedTime != null ? selectedTime!.format(context) : "");

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => HomeScreen()),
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Prescription Details",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold)),
                Text("Add your doctor prescribed medicines",
                    style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [

                  // 💊 MEDICINE NAME
                  TextField(
                    controller: medicineController,
                    decoration: InputDecoration(
                      hintText: "Medicine Name",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  SizedBox(height: 15),

                  // 💉 DOSAGE
                  TextField(
                    controller: dosageController,
                    decoration: InputDecoration(
                      hintText: "Dosage (e.g., 1 tablet)",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  SizedBox(height: 15),

                  // ⏰ TIME PICKER
                  GestureDetector(
                    onTap: pickTime,
                    child: Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      width: double.infinity,
                      child: Text(
                        selectedTime == null
                            ? "Select Time"
                            : selectedTime!.format(context),
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),

                  Spacer(),

                  // 🚀 SAVE BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: EdgeInsets.all(15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                      onPressed: savePrescription,
                      child: Text("Save Prescription"),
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