import 'package:flutter/material.dart';

class PatientDetailsScreen extends StatelessWidget {
  const PatientDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffdddddd),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          "Patient Details",
          style: TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            const SizedBox(height: 20),

            /// 🔥 PATIENT SECTION
            card(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text(
                    "Patient:",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),

                  const Divider(),

                  button("Update Patient"),
                  const SizedBox(height: 10),
                  button("Get an appointment"),
                ],
              ),
            ),

            /// 🔥 CONTACT INFO
            card(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Contact Information:",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Divider(),
                  Text("Email: rudra@gamil.com"),
                  Text("Phone: +8800112233445"),
                ],
              ),
            ),

            /// 🔥 TOTAL APPOINTMENT
            card(
              Column(
                children: const [
                  Text(
                    "Total Appointments:",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Divider(),
                  Text("2", style: TextStyle(fontSize: 18)),
                ],
              ),
            ),

            /// 🔥 SEARCH BUTTON
            card(
              Align(
                alignment: Alignment.centerLeft,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                  ),
                  onPressed: () {},
                  child: const Text("Search"),
                ),
              ),
            ),

            /// 🔥 TABLE
            table(),

            const SizedBox(height: 30),

            footer(),
          ],
        ),
      ),
    );
  }

  /// 🔥 CARD
  Widget card(Widget child) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
          )
        ],
      ),
      child: child,
    );
  }

  /// 🔥 BUTTON
  Widget button(String text) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
        onPressed: () {},
        child: Text(text),
      ),
    );
  }

  /// 🔥 TABLE
  Widget table() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [

          header(),

          row("101", "27.10.24", "Successful"),
          row("102", "27.10.24", "Pending"),
          row("103", "27.10.24", "Pending"),
        ],
      ),
    );
  }

  Widget header() {
    return Container(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: const [
          Expanded(child: Text("Appointment ID")),
          Expanded(child: Text("Date")),
          Expanded(child: Text("Status")),
          Text("Update"),
          SizedBox(width: 10),
          Text("Delete"),
        ],
      ),
    );
  }

  Widget row(String id, String date, String status) {
    return Container(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          Expanded(child: Text(id)),
          Expanded(child: Text(date)),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(4),
              color: status == "Successful"
                  ? Colors.green
                  : const Color(0xffe6d66f),
              child: Text(status),
            ),
          ),
          ElevatedButton(onPressed: () {}, child: const Text("Update")),
          const SizedBox(width: 5),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {},
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }

  /// 🔥 FOOTER
  Widget footer() {
    return Column(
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
        Container(width: 260, height: 1, color: Colors.black26),
        const SizedBox(height: 10),
        const Text(
          "Copyright @ 2024 by Virtual Care.\nAll rights reserved.",
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}