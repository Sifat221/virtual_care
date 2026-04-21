import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/find_doctor_screen.dart';
import '../screens/login_screen.dart';
import '../screens/signup_screen.dart';
import '../screens/contact_screen.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: const Color(0xff1f2a38),
        padding: const EdgeInsets.only(top: 50, left: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// TOP LOGO + CLOSE
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Icon(Icons.local_hospital,
                    color: Colors.green, size: 28),
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.close, color: Colors.white),
                )
              ],
            ),

            const SizedBox(height: 30),

            /// MENU ITEMS
            drawerItem(context, "Home"),
            drawerItem(context, "Find a Doctor"),
            drawerItem(context, "Login"),
            drawerItem(context, "Sign Up"),
            drawerItem(context, "Contact"),
          ],
        ),
      ),
    );
  }

  /// 🔥 Clean Navigation Function
  Widget drawerItem(BuildContext context, String title) {
    return InkWell(
      onTap: () {

        /// Drawer close
        Navigator.pop(context);

        /// Navigation (simple & safe)
        if (title == "Home") {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomeScreen()),
          );
        }
        if (title == "Find a Doctor") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FindDoctorScreen()),
          );
        }
        if (title == "Login") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const LoginScreen()),
          );
        }
        if (title == "Sign Up") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SignupScreen()),
          );
        }
        if (title == "Contact") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ContactScreen()),
          );
        }

        // Future: add other screens here
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Container(
              width: 14,
              height: 14,
              color: Colors.grey[300],
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            )
          ],
        ),
      ),
    );
  }
}