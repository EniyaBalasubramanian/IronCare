import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class TipsScreen extends StatelessWidget {
  const TipsScreen({super.key});


  Widget tipCard(String title, String desc, IconData icon, Color color) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, color: color),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16)),
                SizedBox(height: 5),
                Text(desc),
              ],
            ),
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
                Text("Iron Tips",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold)),
                Text("Improve absorption naturally",
                    style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Column(
                  children: [

                    tipCard(
                      "Take Vitamin C",
                      "Helps your body absorb iron better",
                      Icons.local_drink,
                      Colors.orange,
                    ),

                    tipCard(
                      "Avoid Tea/Coffee",
                      "Blocks iron absorption if taken after meals",
                      Icons.block,
                      Colors.red,
                    ),

                    tipCard(
                      "Eat Iron Rich Foods",
                      "Spinach, beetroot, dates, liver",
                      Icons.restaurant,
                      Colors.green,
                    ),

                    tipCard(
                      "Take Tablets Properly",
                      "Follow doctor prescription strictly",
                      Icons.medication,
                      Colors.blue,
                    ),

                    tipCard(
                      "Avoid Calcium Together",
                      "Calcium reduces iron absorption",
                      Icons.warning,
                      Colors.purple,
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}