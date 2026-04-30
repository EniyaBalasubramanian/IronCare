/*import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_header.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home_screen.dart';
import 'prescription_screen.dart';

class SetupScreen extends StatefulWidget {
  @override
  _SetupScreenState createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {

  // 🔥 CONTROLLERS
  final TextEditingController ferritinController = TextEditingController();
  final TextEditingController ageController = TextEditingController();

  @override
  void dispose() {
    ferritinController.dispose();
    ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [

          AppHeader(
            title: "IronCare",
            subtitle: "Let's set up your profile",
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [

                  // 📅 DATE CARD
                  Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: AppRadius.card,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Today's Date"),
                        Text(
                          "${DateTime.now().day}-${DateTime.now().month}-${DateTime.now().year}",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 20),

                  // 🩸 FERRITIN INPUT
                  TextField(
                    controller: ferritinController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: "Enter your ferritin level",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  // 👤 AGE INPUT
                  TextField(
                    controller: ageController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: "Enter your age",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  Spacer(),

                  // 🚀 BUTTON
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

                      onPressed: () async {

                        final prefs = await SharedPreferences.getInstance();

                        // 🔥 SAFE PARSING
                        int ferritin = int.tryParse(ferritinController.text) ?? 0;
                        int age = int.tryParse(ageController.text) ?? 0;

                        // 💾 SAVE DATA
                        await prefs.setInt('ferritin', ferritin);
                        await prefs.setInt('age', age);

                        // 🚀 NAVIGATION
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => HomeScreen()),
                        );
                      },

                      child: Text("Start Tracking"),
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
}*/

import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_header.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home_screen.dart';
import 'prescription_screen.dart';

class SetupScreen extends StatefulWidget {
  const SetupScreen({super.key});

  @override
  _SetupScreenState createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {

  final TextEditingController ferritinController = TextEditingController();
  final TextEditingController ageController = TextEditingController();

  @override
  void dispose() {
    ferritinController.dispose();
    ageController.dispose();
    super.dispose();
  }

  // 🔥 DOCTOR DIALOG FUNCTION
  void showDoctorDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Doctor Visit"),
        content: Text("Have you visited a doctor?"),
        actions: [

          TextButton(
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.setBool('doctorVisited', true);

              Navigator.pop(context);

              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => PrescriptionScreen()),
              );
            },
            child: Text("Yes"),
          ),

          TextButton(
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.setBool('doctorVisited', false);

              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("⚠️ Please consult a doctor")),
              );

              goToHome(context);
            },
            child: Text("No"),
          ),
        ],
      ),
    );
  }

  // 🔥 NAVIGATION FUNCTION
  void goToHome(BuildContext context) {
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

          AppHeader(
            title: "IronCare",
            subtitle: "Let's set up your profile",
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [

                  // 📅 DATE CARD
                  /*Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: AppRadius.card,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Today's Date"),
                        Text(
                          "${DateTime.now().day}-${DateTime.now().month}-${DateTime.now().year}",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),*/

                  SizedBox(height: 20),

                  // 🩸 FERRITIN INPUT
                  TextField(
                    controller: ferritinController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: "Enter your ferritin level",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  // 👤 AGE INPUT
                  TextField(
                    controller: ageController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: "Enter your age",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  Spacer(),

                  // 🚀 BUTTON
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

                      onPressed: () async {

                        final prefs = await SharedPreferences.getInstance();

                        int ferritin = int.tryParse(ferritinController.text) ?? 0;
                        int age = int.tryParse(ageController.text) ?? 0;

                        await prefs.setInt('ferritin', ferritin);
                        await prefs.setInt('age', age);

                        // 🔥 DOCTOR LOGIC
                        if (ferritin < 10) {
                          showDoctorDialog(context);
                        } else {
                          goToHome(context);
                        }
                      },

                      child: Text("Start Tracking"),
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