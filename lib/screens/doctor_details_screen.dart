import 'package:flutter/material.dart';

class DoctorDetailsScreen extends StatelessWidget {
  const DoctorDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffdddddd),

      /// 🔥 APPBAR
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

      /// 🔥 FIXED BODY (IMPORTANT)
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  /// 🔝 TOP CONTENT
                  Column(
                    children: [

                      const SizedBox(height: 30),

                      /// CARD
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 18),
                        padding: const EdgeInsets.symmetric(
                          vertical: 30,
                          horizontal: 16,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xffeeeeee),
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 12,
                              offset: const Offset(0, 5),
                            )
                          ],
                        ),
                        child: Column(
                          children: [

                            Container(
                              width: 120,
                              height: 120,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xffe6d66f),
                              ),
                            ),

                            const SizedBox(height: 20),

                            const Text(
                              "Name: Dr. Amit Kumar",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                              ),
                            ),

                            const SizedBox(height: 6),
                            const Text("Location: Dhaka", textAlign: TextAlign.center),

                            const SizedBox(height: 2),
                            const Text("Department: Cardiology", textAlign: TextAlign.center),

                            const SizedBox(height: 8),
                            const Text("Designation: Senior Consultant", textAlign: TextAlign.center),

                            const SizedBox(height: 2),
                            const Text("Specialization: Heart Specialist", textAlign: TextAlign.center),

                            const SizedBox(height: 2),
                            const Text("Chamber Time: 10:00 AM - 1:00 PM", textAlign: TextAlign.center),

                            const SizedBox(height: 2),
                            const Text("Days: Monday - Friday", textAlign: TextAlign.center),

                            const SizedBox(height: 20),

                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xffef476f),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 35,
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                elevation: 0,
                              ),
                              onPressed: () {},
                              child: const Text(
                                "Get an Appointment",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 40),
                    ],
                  ),

                  /// 🔻 FOOTER (ALWAYS BOTTOM)
                  Column(
                    children: [

                      const Text(
                        "Follow Us On",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          4,
                              (index) => Container(
                            margin: const EdgeInsets.symmetric(horizontal: 6),
                            width: 26,
                            height: 26,
                            color: const Color(0xffd9d9d9),
                          ),
                        ),
                      ),

                      const SizedBox(height: 14),

                      Container(
                        width: 260,
                        height: 1,
                        color: Colors.black26,
                      ),

                      const SizedBox(height: 12),

                      const Text(
                        "Copyright @ 2024 by Virtual Care.\nAll rights reserved.",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 12, height: 1.4),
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