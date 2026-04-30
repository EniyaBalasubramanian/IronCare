/*
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';
import 'food_screen.dart';
import 'symptoms_screen.dart';
import 'progress_screen.dart';
import 'profile_screen.dart';
import 'tips_screen.dart';
import 'doctor_screen.dart'; // 🔥 NEW

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int ferritin = 0;

  @override
  void initState() {
    super.initState();
    loadFerritin();
  }

  void loadFerritin() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      ferritin = prefs.getInt('ferritin') ?? 0;
    });
  }

  String getStatus() {
    if (ferritin < 10) return "Severe";
    if (ferritin < 30) return "Moderate";
    return "Normal";
  }

  Color getStatusColor() {
    if (ferritin < 10) return Colors.red;
    if (ferritin < 30) return Colors.orange;
    return Colors.green;
  }

  String getConditionText() {
    if (ferritin < 10) return "Low Iron Level";
    if (ferritin < 30) return "Moderate Iron Level";
    return "Healthy Iron Level";
  }

  Color getConditionColor() {
    if (ferritin < 10) return Colors.red;
    if (ferritin < 30) return Colors.orange;
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: Column(
        children: [

          // 🔴 HEADER
          Container(
            padding: EdgeInsets.fromLTRB(20, 50, 20, 20),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(30),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text("IronCare",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold)),

                Text("Wednesday, April 22",
                    style: TextStyle(color: Colors.white70)),

                SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    day("Sun", "19"),
                    day("Mon", "20"),
                    day("Tue", "21"),
                    selectedDay("Wed", "22"),
                    day("Thu", "23"),
                    day("Fri", "24"),
                    day("Sat", "25"),
                  ],
                ),
              ],
            ),
          ),

          // ⚪ BODY
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [

                  // 🧾 FERRITIN CARD
                  Container(
                    margin: EdgeInsets.all(15),
                    padding: EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(color: Colors.grey.shade200, blurRadius: 6)
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Ferritin Level"),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: getStatusColor().withOpacity(0.2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(getStatus(),
                                  style: TextStyle(
                                      color: getStatusColor(),
                                      fontWeight: FontWeight.bold)),
                            )
                          ],
                        ),

                        SizedBox(height: 12),

                        Text("$ferritin ng/mL",
                            style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold)),

                        SizedBox(height: 10),

                        Row(
                          children: [
                            Icon(Icons.warning, color: getConditionColor()),
                            SizedBox(width: 5),
                            Text(getConditionText()),
                          ],
                        ),

                        SizedBox(height: 12),

                        Text("Recovery Day 1"),
                      ],
                    ),
                  ),

                  // 🔥 INSIGHTS GRID
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text("Health Insights",
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold)),

                        SizedBox(height: 15),

                        GridView.count(
                          crossAxisCount: 3,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          children: [

                            buildCard("Symptoms", Icons.list, Colors.pink.shade50, () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => SymptomsScreen()),
                              ).then((_) => loadFerritin());
                            }),

                            buildCard("Food", Icons.restaurant, Colors.green.shade50, () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => FoodScreen()),
                              ).then((_) => loadFerritin());
                            }),

                            buildCard("Progress", Icons.show_chart, Colors.blue.shade50, () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => ProgressScreen()),
                              ).then((_) => loadFerritin());
                            }),

                            buildCard("Profile", Icons.person, Colors.purple.shade50, () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => ProfileScreen()),
                              ).then((_) => loadFerritin());
                            }),

                            buildCard("Tips", Icons.lightbulb, Colors.yellow.shade50, () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => TipsScreen()),
                              ).then((_) => loadFerritin());
                            }),

                            // 🔥 FIXED DOCTOR CARD
                            buildCard("Doctor", Icons.local_hospital, Colors.red.shade50, () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => DoctorScreen()),
                              ).then((_) => loadFerritin());
                            }),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: AppColors.primary,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.restaurant), label: "Plan"),
          BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: "Progress"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  Widget day(String d, String n) {
    return Column(
      children: [
        Text(d, style: TextStyle(color: Colors.white70)),
        SizedBox(height: 5),
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white24,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(n, style: TextStyle(color: Colors.white)),
        )
      ],
    );
  }

  Widget selectedDay(String d, String n) {
    return Column(
      children: [
        Text(d, style: TextStyle(color: Colors.white)),
        SizedBox(height: 5),
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(n,
              style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold)),
        )
      ],
    );
  }

  Widget buildCard(String title, IconData icon, Color bg, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.primary),
            SizedBox(height: 8),
            Text(title, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}*/


import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';
import 'food_screen.dart';
import 'symptoms_screen.dart';
import 'progress_screen.dart';
import 'profile_screen.dart';
import 'tips_screen.dart';
import 'doctor_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int ferritin = 0;
  DateTime now = DateTime.now();

  @override
  void initState() {
    super.initState();
    loadFerritin();
  }

  void loadFerritin() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      ferritin = prefs.getInt('ferritin') ?? 0;
    });
  }

  // 🔥 STATUS
  String getStatus() {
    if (ferritin < 10) return "Severe";
    if (ferritin < 30) return "Moderate";
    return "Normal";
  }

  Color getStatusColor() {
    if (ferritin < 10) return Colors.red;
    if (ferritin < 30) return Colors.orange;
    return Colors.green;
  }

  String getConditionText() {
    if (ferritin < 10) return "Low Iron Level";
    if (ferritin < 30) return "Moderate Iron Level";
    return "Healthy Iron Level";
  }

  Color getConditionColor() {
    if (ferritin < 10) return Colors.red;
    if (ferritin < 30) return Colors.orange;
    return Colors.green;
  }

  // 🔥 DATE FORMAT
  String getFormattedDate() {
    List<String> days = [
      "Sunday","Monday","Tuesday","Wednesday",
      "Thursday","Friday","Saturday"
    ];

    List<String> months = [
      "January","February","March","April",
      "May","June","July","August",
      "September","October","November","December"
    ];

    String dayName = days[now.weekday % 7];
    String monthName = months[now.month - 1];

    return "$dayName, $monthName ${now.day}";
  }

  // 🔥 CALENDAR LIST (7 DAYS)
  List<DateTime> getWeekDays() {
    return List.generate(7, (index) {
      return now.subtract(Duration(days: now.weekday - 1 - index));
    });
  }

  @override
  Widget build(BuildContext context) {

    List<DateTime> weekDays = getWeekDays();

    return Scaffold(
      backgroundColor: AppColors.background,

      body: Column(
        children: [

          // 🔴 HEADER
          Container(
            padding: EdgeInsets.fromLTRB(20, 50, 20, 20),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(30),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text("IronCare",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold)),

                Text(getFormattedDate(),
                    style: TextStyle(color: Colors.white70)),

                SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: weekDays.map((date) {

                    bool isToday =
                        date.day == now.day &&
                        date.month == now.month &&
                        date.year == now.year;

                    return Column(
                      children: [

                        Text(
                          ["Sun","Mon","Tue","Wed","Thu","Fri","Sat"][date.weekday % 7],
                          style: TextStyle(
                            color: isToday ? Colors.white : Colors.white70,
                          ),
                        ),

                        SizedBox(height: 5),

                        Container(
                          padding: EdgeInsets.all(isToday ? 10 : 8),
                          decoration: BoxDecoration(
                            color: isToday ? Colors.white : Colors.white24,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            "${date.day}",
                            style: TextStyle(
                              color: isToday
                                  ? AppColors.primary
                                  : Colors.white,
                              fontWeight: isToday
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ],
            ),
          ),

          // ⚪ BODY
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [

                  // 🧾 FERRITIN CARD
                  Container(
                    margin: EdgeInsets.all(15),
                    padding: EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(color: Colors.grey.shade200, blurRadius: 6)
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Ferritin Level"),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: getStatusColor().withOpacity(0.2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(getStatus(),
                                  style: TextStyle(
                                      color: getStatusColor(),
                                      fontWeight: FontWeight.bold)),
                            )
                          ],
                        ),

                        SizedBox(height: 12),

                        Text("$ferritin ng/mL",
                            style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold)),

                        SizedBox(height: 10),

                        Row(
                          children: [
                            Icon(Icons.warning, color: getConditionColor()),
                            SizedBox(width: 5),
                            Text(getConditionText()),
                          ],
                        ),

                        SizedBox(height: 12),

                        Text("Recovery Day 1"),
                      ],
                    ),
                  ),

                  // 🔥 INSIGHTS GRID
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text("Health Insights",
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold)),

                        SizedBox(height: 15),

                        GridView.count(
                          crossAxisCount: 3,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          children: [

                            buildCard("Symptoms", Icons.list, Colors.pink.shade50, () {
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (_) => SymptomsScreen()))
                                  .then((_) => loadFerritin());
                            }),

                            buildCard("Food", Icons.restaurant, Colors.green.shade50, () {
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (_) => FoodScreen()))
                                  .then((_) => loadFerritin());
                            }),

                            buildCard("Progress", Icons.show_chart, Colors.blue.shade50, () {
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (_) => ProgressScreen()))
                                  .then((_) => loadFerritin());
                            }),

                            buildCard("Profile", Icons.person, Colors.purple.shade50, () {
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (_) => ProfileScreen()))
                                  .then((_) => loadFerritin());
                            }),

                            buildCard("Tips", Icons.lightbulb, Colors.yellow.shade50, () {
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (_) => TipsScreen()))
                                  .then((_) => loadFerritin());
                            }),

                            buildCard("Doctor", Icons.local_hospital, Colors.red.shade50, () {
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (_) => DoctorScreen()))
                                  .then((_) => loadFerritin());
                            }),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: AppColors.primary,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.restaurant), label: "Plan"),
          BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: "Progress"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  Widget buildCard(String title, IconData icon, Color bg, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.primary),
            SizedBox(height: 8),
            Text(title, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}