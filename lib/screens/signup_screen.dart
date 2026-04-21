import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffdddddd),

      /// APPBAR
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

                  /// 🔝 SIGNUP CARD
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            const Center(
                              child: Text(
                                "Create an account",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),

                            const SizedBox(height: 10),

                            /// IMAGE PLACEHOLDER
                            Center(
                              child: Container(
                                width: 30,
                                height: 30,
                                color: Colors.grey[300],
                              ),
                            ),

                            const SizedBox(height: 15),

                            /// FULL NAME
                            const Text("Full Name"),
                            const TextField(
                              decoration: InputDecoration(
                                hintText: "Enter your name",
                              ),
                            ),

                            const SizedBox(height: 10),

                            /// GENDER
                            const Text("Gender"),
                            Row(
                              children: const [
                                Radio(value: 1, groupValue: 1, onChanged: null),
                                Text("Male"),
                                Radio(value: 2, groupValue: 1, onChanged: null),
                                Text("Female"),
                                Radio(value: 3, groupValue: 1, onChanged: null),
                                Text("Prefer not to say"),
                              ],
                            ),

                            const SizedBox(height: 10),

                            /// EMAIL
                            const Text("Email"),
                            const TextField(
                              decoration: InputDecoration(
                                hintText: "Enter your email",
                              ),
                            ),

                            const SizedBox(height: 10),

                            /// PASSWORD
                            const Text("Password"),
                            const TextField(
                              obscureText: true,
                              decoration: InputDecoration(
                                hintText: "Enter your password",
                              ),
                            ),

                            const SizedBox(height: 10),

                            /// CONFIRM PASSWORD
                            const Text("Confirm Password"),
                            const TextField(
                              obscureText: true,
                              decoration: InputDecoration(
                                hintText: "Confirm your password",
                              ),
                            ),

                            const SizedBox(height: 12),

                            const Text(
                              "By creating this account you accept terms of services",
                              style: TextStyle(fontSize: 12),
                            ),

                            const SizedBox(height: 12),

                            /// CREATE BUTTON
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xff1ec98f),
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                ),
                                onPressed: () {},
                                child: const Text(
                                  "Create an account",
                                  style: TextStyle(color: Colors.black),
                                ),
                              ),
                            ),

                            const SizedBox(height: 10),

                            /// GOOGLE BUTTON
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                border: Border.all(),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    width: 20,
                                    height: 20,
                                    color: Colors.grey[300],
                                  ),
                                  const SizedBox(width: 10),
                                  const Text("Register with Google"),
                                ],
                              ),
                            ),

                            const SizedBox(height: 10),

                            /// FACEBOOK BUTTON
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                border: Border.all(),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    width: 20,
                                    height: 20,
                                    color: Colors.grey[300],
                                  ),
                                  const SizedBox(width: 10),
                                  const Text("Register with Facebook"),
                                ],
                              ),
                            ),

                            const SizedBox(height: 12),

                            /// LOGIN TEXT
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Text("Already have an account? "),
                                Text(
                                  "Login",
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

                  /// 🔻 FOOTER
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