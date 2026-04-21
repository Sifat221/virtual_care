import 'package:flutter/material.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffdddddd),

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

                  /// 🔝 CONTENT
                  Column(
                    children: [

                      const SizedBox(height: 40),

                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: const Color(0xffeeeeee),
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                            )
                          ],
                        ),
                        child: Column(
                          children: [

                            /// ICON + TITLE
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [

                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: const BoxDecoration(
                                    color: Color(0xffe6d66f),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.headphones, size: 28),
                                ),

                                const SizedBox(width: 10),

                                const Text(
                                  "Contact Us",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),

                            /// PHONE
                            contactBox(Icons.call, "+8800112233445"),

                            const SizedBox(height: 12),

                            /// EMAIL
                            contactBox(Icons.email_outlined, "virtualcare@gmail.com"),

                            const SizedBox(height: 12),

                            /// ADDRESS
                            contactBox(Icons.location_on, "Dhaka, Bangladesh"),

                            const SizedBox(height: 12),

                            /// WORKING HOURS
                            contactBox(Icons.access_time, "Mon - Fri | 10AM - 6PM"),

                            const SizedBox(height: 20),

                            /// BUTTONS
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [

                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xff1ec98f),
                                  ),
                                  onPressed: () {},
                                  child: const Text("Send Message",
                                      style: TextStyle(color: Colors.black)),
                                ),

                                const SizedBox(width: 10),

                                OutlinedButton(
                                  onPressed: () {},
                                  child: const Text("View Map"),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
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

  /// 🔥 reusable box
  Widget contactBox(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xffe6d66f), width: 2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon),
          const SizedBox(width: 8),
          Text(text),
        ],
      ),
    );
  }
}