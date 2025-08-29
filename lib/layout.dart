import 'package:flutter/material.dart';


class Layout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BudgetHomePage(),
    );
  }
}

class BudgetHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // -------- Header --------
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundImage: NetworkImage(
                            "https://i.pravatar.cc/150?img=3",
                          ),
                        ),
                        SizedBox(width: 10),
                        Text(
                          "Alo Store ",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.notifications, color: Colors.blue),
                        SizedBox(width: 10),
                        Icon(Icons.settings, color: Colors.blue),
                      ],
                    ),
                  ],
                ),
              ),

              // -------- Budget Card --------
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.blue[700],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Your budget",
                        style: TextStyle(color: Colors.white, fontSize: 16)),
                    SizedBox(height: 5),
                    Text("\$ 2.868.000,00",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold)),
                    SizedBox(height: 20),

                    // Incomes & Spending
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildSmallCard(
                          icon: Icons.arrow_upward,
                          title: "Incomes",
                          amount: "\$ 700.000,00",
                          date: "From January 1 to January 31",
                          color: Colors.green,
                        ),
                        _buildSmallCard(
                          icon: Icons.arrow_downward,
                          title: "Spending",
                          amount: "\$ 90.000,00",
                          date: "From January 1 to January 31",
                          color: Colors.red,
                        ),
                      ],
                    )
                  ],
                ),
              ),

              // -------- Tabs --------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Categories",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    Text("View All",
                        style: TextStyle(
                            color: Colors.blue,
                            fontSize: 14,
                            fontWeight: FontWeight.w500)),
                  ],
                ),
              ),

              SizedBox(height: 10),

              // -------- Categories List --------
              _buildCategoryItem(
                  icon: Icons.local_pizza,
                  title: "Food & Drink",
                  amount: "\$ 391.254,01",
                  percent: "1.8%",
                  color: Colors.green),
              _buildCategoryItem(
                  icon: Icons.tv,
                  title: "Electronics",
                  amount: "\$ 3.176.254,01",
                  percent: "43.6%",
                  color: Colors.green),
              _buildCategoryItem(
                  icon: Icons.health_and_safety,
                  title: "Health",
                  amount: "\$ 38,01",
                  percent: "25.8%",
                  color: Colors.red),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSmallCard(
      {required IconData icon,
      required String title,
      required String amount,
      required String date,
      required Color color}) {
    return Container(
      width: 150,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          SizedBox(height: 5),
          Text(title, style: TextStyle(color: Colors.white, fontSize: 14)),
          SizedBox(height: 5),
          Text(amount,
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          SizedBox(height: 5),
          Text(date,
              style: TextStyle(color: Colors.white70, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(
      {required IconData icon,
      required String title,
      required String amount,
      required String percent,
      required Color color}) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.grey.shade300, blurRadius: 5),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, size: 40, color: Colors.blue),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text(amount,
                    style: TextStyle(
                        fontSize: 14,
                        color: Colors.black.withOpacity(0.6))),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(percent,
                style: TextStyle(color: color, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}