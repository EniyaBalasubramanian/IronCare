import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';

class SymptomsScreen extends StatefulWidget {
  const SymptomsScreen({super.key});

  @override
  _SymptomsScreenState createState() => _SymptomsScreenState();
}

class _SymptomsScreenState extends State<SymptomsScreen> {

  List<String> allSymptoms = [
    "Fatigue",
    "Dizziness",
    "Weakness",
    "Hair Fall",
    "Shortness of Breath",
    "Pale Skin",
  ];

  List<String> selectedSymptoms = [];

  // 💾 SAVE
  void saveSymptoms() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('symptoms', selectedSymptoms);

    if (selectedSymptoms.length >= 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("⚠️ Multiple symptoms detected. Consult doctor")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Symptoms saved")),
      );
    }

    Navigator.pop(context);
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
                Text("Log Symptoms",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold)),
                Text("Select what you feel today",
                    style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [

                  // 🔥 ENROLLED SYMPTOMS CONTAINER
                  if (selectedSymptoms.isNotEmpty)
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(15),
                      margin: EdgeInsets.only(bottom: 15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade200,
                            blurRadius: 5,
                          )
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text("Enrolled Symptoms",
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold)),

                          SizedBox(height: 10),

                          Column(
                            children: selectedSymptoms.map((symptom) {
                              return Container(
                                margin: EdgeInsets.only(bottom: 8),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 10),
                                decoration: BoxDecoration(
                                  color: Colors.pink.shade50,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(symptom),
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          selectedSymptoms.remove(symptom);
                                        });
                                      },
                                      child: Icon(Icons.close,
                                          size: 18, color: Colors.red),
                                    )
                                  ],
                                ),
                              );
                            }).toList(),
                          )
                        ],
                      ),
                    ),

                  // 📋 REMAINING LIST
                  Expanded(
                    child: ListView(
                      children: allSymptoms
                          .where((s) => !selectedSymptoms.contains(s))
                          .map((symptom) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedSymptoms.add(symptom);
                            });
                          },
                          child: Container(
                            margin: EdgeInsets.only(bottom: 10),
                            padding: EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(symptom),
                          ),
                        );
                      }).toList(),
                    ),
                  ),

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
                      onPressed: saveSymptoms,
                      child: Text("Save Symptoms"),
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