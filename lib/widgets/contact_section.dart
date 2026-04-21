import 'package:flutter/material.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),

      child: Column(
        children: [

          const CircleAvatar(
            radius: 28,
            backgroundColor: Color(0xfff4d56f),
            child: Icon(Icons.headphones),
          ),

          const SizedBox(height: 10),

          const Text(
            "Contact Us",
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 15),

          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.amber),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text("+8800112233445"),
          ),

          const SizedBox(height: 10),

          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.amber),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text("virtualcare@gmail.com"),
          ),

          const SizedBox(height: 20),

          const Text("Follow Us On"),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
                4,
                    (index) => Container(
                  margin: const EdgeInsets.all(5),
                  width: 20,
                  height: 20,
                  color: Colors.grey[300],
                )),
          ),

          const SizedBox(height: 10),

          const Text(
            "Copyright © 2024 by Virtual Care.\nAll rights reserved.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12),
          )
        ],
      ),
    );
  }
}