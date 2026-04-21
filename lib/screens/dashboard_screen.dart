import 'package:flutter/material.dart';
import '../screens/patient_details_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffdddddd),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          "Dashboard",
          style: TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            const SizedBox(height: 20),

            const Text(
              "Appointments Status",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            statusCard("Total", "10", Colors.blue),
            statusCard("Successful", "7", const Color(0xff1ec98f)),
            statusCard("Pending", "3", const Color(0xffe6d66f)),

            const SizedBox(height: 20),

            sectionTitle("Patients:"),

            button("Add New Patient", Colors.blue),

            patientTable(context),

            const SizedBox(height: 20),

            sectionTitle("Appointments:"),

            button("Add New Appointment", const Color(0xff1ec98f)),

            appointmentTable(),

            const SizedBox(height: 30),

            footer(),
          ],
        ),
      ),
    );
  }

  /// STATUS CARD
  Widget statusCard(String title, String value, Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 6,
          )
        ],
      ),
      child: Column(
        children: [
          Text(title, style: const TextStyle(color: Colors.white)),
          const Divider(color: Colors.white, indent: 50, endIndent: 50),
          Text(value, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }

  /// SECTION TITLE
  Widget sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Text(
            text,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  /// BUTTON
  Widget button(String text, Color color) {
    return Container(
      margin: const EdgeInsets.all(10),
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: color),
        onPressed: () {},
        child: Text(text),
      ),
    );
  }

  /// 🔥 PATIENT TABLE (NAVIGATION FIXED)
  Widget patientTable(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          tableHeader(["Profile", "Patient Name", "Phone"]),
          patientRow(context, "Ovi Mondal"),
          patientRow(context, "Nadim Mahmud"),
          patientRow(context, "Rumi Akter Riya"),
        ],
      ),
    );
  }

  Widget patientRow(BuildContext context, String name) {
    return Container(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [

          /// 🔥 VIEW PROFILE CLICK
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PatientDetailsScreen(),
                ),
              );
            },
            child: const Text("View Profile"),
          ),

          const SizedBox(width: 10),

          Expanded(child: Text(name)),
          const Expanded(child: Text("00112233445")),
        ],
      ),
    );
  }

  /// APPOINTMENT TABLE
  Widget appointmentTable() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          tableHeader(["ID", "Date", "Status", "Update", "Delete"]),
          appointmentRow("101", "27.10.24", "Successful"),
          appointmentRow("102", "27.10.24", "Pending"),
          appointmentRow("103", "27.10.24", "Pending"),
        ],
      ),
    );
  }

  Widget tableHeader(List<String> titles) {
    return Container(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: titles.map((e) => Expanded(child: Text(e))).toList(),
      ),
    );
  }

  Widget appointmentRow(String id, String date, String status) {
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

  /// FOOTER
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