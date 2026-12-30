import 'package:flutter/material.dart';

class RoommatePage extends StatelessWidget {
  const RoommatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          Text(
            "Roommates",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
          ),
          SizedBox(height: 4),
          Text("Meet people looking for a place to share"),
          SizedBox(height: 20),
          _RoommateCard(
            name: "Rix Prajapati",
            age: "24",
            location: "Looking in Kathmandu",
            about: "Student · Clean and easygoing · Move-in flexible",
            initials: "RP",
          ),
          SizedBox(height: 14),
          _RoommateCard(
            name: "Suraj Maharjan",
            age: "27",
            location: "Looking in Lalitpur",
            about: "Graphic designer · Loves cooking · Move-in in June",
            initials: "SM",
          ),
          SizedBox(height: 14),
          _RoommateCard(
            name: "Nelish Maharjan",
            age: "25",
            location: "Looking in Bhaktapur",
            about: "IT professional · Quiet and tidy · Move-in in July",
            initials: "NM",
          ),
          SizedBox(height: 14),
          _RoommateCard(
            name: "Alex Maharjan",
            age: "26",
            location: "Looking in Kirtipur",
            about: "Photographer · Friendly and considerate · Move-in flexible",
            initials: "AM",
          ),
        ],
      ),
    );
  }
}

class _RoommateCard extends StatelessWidget {
  final String name;
  final String age;
  final String location;
  final String about;
  final String initials;

  const _RoommateCard({
    required this.name,
    required this.age,
    required this.location,
    required this.about,
    required this.initials,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.red.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: Colors.red.shade50,
                child: Text(
                  initials,
                  style: const TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  "$name, $age",
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Icon(Icons.favorite_border_rounded, color: Colors.red),
            ],
          ),
          const SizedBox(height: 12),
          Text(location, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(about, style: TextStyle(color: Colors.grey.shade600)),
        ],
      ),
    );
  }
}
