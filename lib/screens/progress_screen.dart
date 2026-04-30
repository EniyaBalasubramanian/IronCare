/*import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';

class ProgressScreen extends StatefulWidget {
  @override
  _ProgressScreenState createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {

  List<int> ferritinHistory = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    final prefs = await SharedPreferences.getInstance();

    int currentFerritin = prefs.getInt('ferritin') ?? 0;

    List<String>? stored = prefs.getStringList('history');

    if (stored != null) {
      ferritinHistory = stored.map((e) => int.parse(e)).toList();
    }

    // 🔥 IMPORTANT FIX: ensure latest value is added
    if (ferritinHistory.isEmpty || ferritinHistory.last != currentFerritin) {
      ferritinHistory.add(currentFerritin);
    }

    // 💾 Save back updated history
    await prefs.setStringList(
      'history',
      ferritinHistory.map((e) => e.toString()).toList(),
    );

    setState(() {});
  }

  String getStatus(int value) {
    if (value < 10) return "Severe";
    if (value < 30) return "Moderate";
    return "Normal";
  }

  Color getStatusColor(int value) {
    if (value < 10) return Colors.red;
    if (value < 30) return Colors.orange;
    return Colors.green;
  }

  void addNewValue() async {
    final prefs = await SharedPreferences.getInstance();

    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Add Ferritin Level"),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(hintText: "Enter value"),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              int value = int.tryParse(controller.text) ?? 0;

              ferritinHistory.add(value);

              await prefs.setStringList(
                'history',
                ferritinHistory.map((e) => e.toString()).toList(),
              );

              await prefs.setInt('ferritin', value);

              Navigator.pop(context);
              setState(() {});
            },
            child: Text("Save"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    int current = ferritinHistory.isNotEmpty ? ferritinHistory.last : 0;

    return Scaffold(
      backgroundColor: AppColors.background,

      body: Column(
        children: [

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
                Text("Progress",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold)),
                Text("Track your improvement",
                    style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [

                  // 📈 HISTORY DISPLAY
                  Container(
                    height: 150,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        "Trend: ${ferritinHistory.join(" → ")}",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  // 🧾 CURRENT
                  Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Current Level"),
                        SizedBox(height: 5),
                        Text("$current ng/mL",
                            style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold)),
                        SizedBox(height: 10),
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: getStatusColor(current).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(getStatus(current),
                              style: TextStyle(
                                  color: getStatusColor(current))),
                        )
                      ],
                    ),
                  ),

                  Spacer(),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: addNewValue,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: EdgeInsets.all(15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                      child: Text("Log New Ferritin Level"),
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

/*import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';

class ProgressScreen extends StatefulWidget {
  @override
  _ProgressScreenState createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {

  List<int> ferritinHistory = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    final prefs = await SharedPreferences.getInstance();

    int current = prefs.getInt('ferritin') ?? 0;

    List<String>? stored = prefs.getStringList('history');

    // 🔥 RESET LOGIC (NEW SESSION FIX)
    if (stored == null || stored.isEmpty) {
      ferritinHistory = [current];
    } else {
      ferritinHistory = stored.map((e) => int.parse(e)).toList();

      // avoid duplicate last value
      if (ferritinHistory.last != current) {
        ferritinHistory.add(current);
      }
    }

    await prefs.setStringList(
      'history',
      ferritinHistory.map((e) => e.toString()).toList(),
    );

    setState(() {});
  }

  String getStatus(int value) {
    if (value < 10) return "Severe";
    if (value < 30) return "Moderate";
    return "Normal";
  }

  Color getColor(int value) {
    if (value < 10) return Colors.red;
    if (value < 30) return Colors.orange;
    return Colors.green;
  }

  void addNewValue() async {
    final prefs = await SharedPreferences.getInstance();

    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Update Ferritin Level"),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(hintText: "Enter value"),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              int value = int.tryParse(controller.text) ?? 0;

              ferritinHistory.add(value);

              await prefs.setStringList(
                'history',
                ferritinHistory.map((e) => e.toString()).toList(),
              );

              await prefs.setInt('ferritin', value);

              Navigator.pop(context);
              setState(() {});
            },
            child: Text("Save"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    int current =
        ferritinHistory.isNotEmpty ? ferritinHistory.last : 0;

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
                Text("Progress",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold)),
                Text("Track your improvement",
                    style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [

                  // 🔥 TREND CARD (FIXED UI)
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade200,
                          blurRadius: 6,
                        )
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Ferritin Trend",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16)),

                        SizedBox(height: 10),

                        Text(
                          ferritinHistory.join(" → "),
                          style: TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 20),

                  // 🧾 CURRENT CARD
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Current Level"),
                        SizedBox(height: 5),
                        Text("$current ng/mL",
                            style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold)),

                        SizedBox(height: 10),

                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: getColor(current).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(getStatus(current),
                              style: TextStyle(
                                  color: getColor(current))),
                        )
                      ],
                    ),
                  ),

                  Spacer(),

                  // 🚀 BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: addNewValue,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: EdgeInsets.all(15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                      child: Text("Log New Ferritin Level"),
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
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  _ProgressScreenState createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {

  int current = 0;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      current = prefs.getInt('ferritin') ?? 0;
    });
  }

  String getStatus(int value) {
    if (value < 10) return "Severe";
    if (value < 30) return "Moderate";
    return "Normal";
  }

  Color getColor(int value) {
    if (value < 10) return Colors.red;
    if (value < 30) return Colors.orange;
    return Colors.green;
  }

  void updateFerritin() async {
    final prefs = await SharedPreferences.getInstance();

    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Update Ferritin Level"),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(hintText: "Enter value"),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              int value = int.tryParse(controller.text) ?? 0;

              await prefs.setInt('ferritin', value);

              Navigator.pop(context);

              loadData(); // 🔥 refresh UI
            },
            child: Text("Save"),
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Progress",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold)),
                Text("Track your ferritin improvement",
                    style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [

                  // 🧾 CURRENT LEVEL CARD (ONLY)
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade200,
                          blurRadius: 6,
                        )
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text("Current Level"),

                        SizedBox(height: 5),

                        Text("$current ng/mL",
                            style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold)),

                        SizedBox(height: 10),

                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: getColor(current).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(getStatus(current),
                              style: TextStyle(
                                  color: getColor(current),
                                  fontWeight: FontWeight.bold)),
                        ),

                        SizedBox(height: 15),

                        Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.trending_up, color: Colors.green),
                              SizedBox(width: 10),
                              Text("Keep improving 💪"),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),

                  Spacer(),

                  // 🚀 BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: updateFerritin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: EdgeInsets.all(15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                      child: Text("Log New Ferritin Level"),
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