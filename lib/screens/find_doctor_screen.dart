import 'package:flutter/material.dart';
import '../screens/doctor_details_screen.dart';
import '../services/api_service.dart';

class FindDoctorScreen extends StatefulWidget {
  const FindDoctorScreen({super.key});

  @override
  State<FindDoctorScreen> createState() => _FindDoctorScreenState();
}

class _FindDoctorScreenState extends State<FindDoctorScreen> {

  String location = "Uttara";
  String hospital = "City Hospital";
  String department = "Cardiology";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Find Doctor",
          style: TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: Column(
        children: [

          /// FILTER SECTION
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey[200],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text("Select Location"),
                const SizedBox(height: 6),
                dropdown(location, ["Uttara", "Mirpur", "Dhanmondi"],
                        (val) => setState(() => location = val!)),

                const SizedBox(height: 12),

                const Text("Select Hospital"),
                dropdown(hospital, ["City Hospital", "Square Hospital"],
                        (val) => setState(() => hospital = val!)),

                const SizedBox(height: 12),

                const Text("Select Department"),
                dropdown(department, ["Cardiology", "ENT", "Nutrition"],
                        (val) => setState(() => department = val!)),

                const SizedBox(height: 14),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffef476f),
                  ),
                  onPressed: () {},
                  child: const Text("Find"),
                )
              ],
            ),
          ),

          /// 🔥 API DOCTOR LIST
          Expanded(
            child: FutureBuilder(
              future: getDoctors(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return const Center(child: Text("Error loading data"));
                }

                final data = snapshot.data;

                return ListView.builder(
                  itemCount: data!.length,
                  itemBuilder: (context, index) {
                    final doctor = data[index];

                    return doctorCard(
                      context,
                      doctor['name'] ?? "No Name",
                      doctor['email'] ?? "No Data",
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// DROPDOWN
  Widget dropdown(String value, List<String> items,
      Function(String?) onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black45),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButton<String>(
        value: value,
        isExpanded: true,
        underline: const SizedBox(),
        items: items.map((item) {
          return DropdownMenuItem(
            value: item,
            child: Text(item),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }

  /// 🔥 UPDATED DOCTOR CARD (DYNAMIC DATA)
  Widget doctorCard(BuildContext context, String name, String info) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      padding: const EdgeInsets.symmetric(vertical: 25),
      decoration: BoxDecoration(
        color: const Color(0xffeeeeee),
      ),
      child: Column(
        children: [

          Container(
            width: 90,
            height: 90,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xffe6d66f),
            ),
          ),

          const SizedBox(height: 15),

          /// 🔥 HERE (API DATA)
          Text(
            "Name: $name",
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 4),

          Text("Email: $info"),

          const SizedBox(height: 12),

          ElevatedButton(
            onPressed: () {},
            child: const Text("View Details"),
          )
        ],
      ),
    );
  }
}