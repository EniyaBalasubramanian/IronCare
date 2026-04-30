import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class FoodScreen extends StatelessWidget {
  const FoodScreen({super.key});


  Widget foodCard(String time, String food) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(Icons.restaurant, color: AppColors.primary),
          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(time,
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16)),
              Text(food),
            ],
          )
        ],
      ),
    );
  }

  Widget avoidCard(String food) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Icon(Icons.cancel, color: Colors.red),
          SizedBox(width: 10),
          Text(food),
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
                Text("Today's Food Plan",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold)),
                Text("Boost your iron levels",
                    style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // 🍳 FOOD PLAN
                    foodCard("Morning", "Iron tablet + Orange juice"),
                    foodCard("Lunch", "Spinach + Dal + Rice"),
                    foodCard("Evening", "Dates + Nuts"),
                    foodCard("Dinner", "Beetroot + Chapati"),

                    SizedBox(height: 20),

                    // 🚫 AVOID FOODS
                    Text("Foods to Avoid",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold)),

                    SizedBox(height: 10),

                    avoidCard("Tea / Coffee after meals"),
                    avoidCard("Calcium-rich foods with iron"),
                    avoidCard("Processed junk food"),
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