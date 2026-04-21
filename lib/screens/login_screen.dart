import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffdddddd),

      /// APPBAR (same as others)
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: const Icon(Icons.menu, color: Colors.black),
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
            ),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.person_outline, color: Colors.black),
          )
        ],
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  /// 🔝 LOGIN CARD
                  Column(
                    children: [

                      const SizedBox(height: 30),

                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 18),
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: const Color(0xffeeeeee),
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 10,
                            )
                          ],
                        ),
                        child: Column(
                          children: [

                            const Text(
                              "Welcome Back",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),

                            const SizedBox(height: 10),

                            /// SOCIAL ICON PLACEHOLDER
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                2,
                                    (index) => Container(
                                  margin: const EdgeInsets.symmetric(horizontal: 6),
                                  width: 26,
                                  height: 26,
                                  color: Colors.grey[300],
                                ),
                              ),
                            ),

                            const SizedBox(height: 15),

                            /// OR LINE
                            Row(
                              children: [
                                const Expanded(child: Divider()),
                                const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                  child: Text("Or use email"),
                                ),
                                const Expanded(child: Divider()),
                              ],
                            ),

                            const SizedBox(height: 15),

                            /// EMAIL
                            const Align(
                              alignment: Alignment.centerLeft,
                              child: Text("Email"),
                            ),
                            TextField(
                              decoration: const InputDecoration(
                                hintText: "Enter your email",
                              ),
                            ),

                            const SizedBox(height: 10),

                            /// PASSWORD
                            const Align(
                              alignment: Alignment.centerLeft,
                              child: Text("Password"),
                            ),
                            TextField(
                              obscureText: true,
                              decoration: const InputDecoration(
                                hintText: "Enter your password",
                              ),
                            ),

                            const SizedBox(height: 10),

                            const Text("Forget Password?"),

                            const SizedBox(height: 15),

                            /// LOGIN BUTTON
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xff1ec98f),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 60,
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              onPressed: () {},
                              child: const Text(
                                "Login",
                                style: TextStyle(color: Colors.black),
                              ),
                            ),

                            const SizedBox(height: 10),

                            /// SIGN UP TEXT
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Text("Don't have an account? "),
                                Text(
                                  "Sign Up",
                                  style: TextStyle(color: Color(0xff1ec98f)),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),

                  /// 🔻 FOOTER (same)
                  Column(
                    children: [

                      const Text("Follow Us On"),
                      const SizedBox(height: 10),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          4,
                              (index) => Container(
                            margin: const EdgeInsets.symmetric(horizontal: 6),
                            width: 26,
                            height: 26,
                            color: Colors.grey[300],
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      Container(
                        width: 260,
                        height: 1,
                        color: Colors.black26,
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        "Copyright @ 2024 by Virtual Care.\nAll rights reserved.",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 12),
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}