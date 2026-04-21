import 'package:flutter/material.dart';
import '../widgets/location_card.dart';
import '../widgets/department_card.dart';
import '../widgets/contact_section.dart';
import '../widgets/custom_drawer.dart';
import '../screens/dashboard_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CustomDrawer(),
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        /// MENU
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),

        /// TITLE
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.local_hospital, color: Colors.green),
            SizedBox(width: 6),
            Text(
              "Virtual Care",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),

        /// 🔥 PROFILE MENU ADDED
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.person_outline, color: Colors.black),
            onSelected: (value) {
              if (value == "dashboard") {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DashboardScreen(),
                  ),
                );
              } else if (value == "logout") {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Logged out")),
                );
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: "dashboard",
                child: Row(
                  children: [
                    Icon(Icons.dashboard, size: 18),
                    SizedBox(width: 8),
                    Text("Dashboard"),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: "logout",
                child: Row(
                  children: [
                    Icon(Icons.logout, size: 18),
                    SizedBox(width: 8),
                    Text("Sign Out"),
                  ],
                ),
              ),
            ],
          )
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            /// HERO SECTION
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
              color: const Color(0xffd7e6de),
              child: Row(
                children: [

                  Expanded(
                    flex: 5,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        const Text(
                          "Find and get\nappointment",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        const Text(
                          "Easy Searching, less timing and Immediate booking.",
                        ),

                        const SizedBox(height: 16),

                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xff1ec98f),
                          ),
                          onPressed: () {},
                          child: const Text(
                            "Find a Doctor",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    flex: 5,
                    child: Image.asset(
                      "assets/doctor.jpg",
                      height: 160,
                      fit: BoxFit.contain,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// LOCATION TITLE
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: Color(0xffd8efe5),
                  child: Icon(Icons.location_on, color: Colors.green),
                ),
                SizedBox(width: 8),
                Text(
                  "Locations We Covered",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                )
              ],
            ),

            const LocationCard(image: "assets/uttara.jpg", title: "Uttara"),
            const LocationCard(image: "assets/mirpur.jpg", title: "Mirpur"),
            const LocationCard(image: "assets/dhanmondi.jpg", title: "Dhanmondi"),
            const LocationCard(image: "assets/gulshan.jpg", title: "Gulshan"),
            const LocationCard(image: "assets/bashundhara.jpg", title: "Bashundhara"),
            const LocationCard(image: "assets/jatrabari.jpg", title: "Jatrabari"),

            const SizedBox(height: 30),

            /// DEPARTMENTS
            const Text(
              "Departments",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),

            const SizedBox(height: 20),

            const DepartmentCard(icon: Icons.medical_services, title: "Medicine"),
            const DepartmentCard(icon: Icons.favorite, title: "Cardiology"),
            const DepartmentCard(icon: Icons.restaurant, title: "Nutrition"),
            const DepartmentCard(icon: Icons.hearing, title: "ENT"),

            const SizedBox(height: 30),

            const ContactSection(),
          ],
        ),
      ),
    );
  }
}