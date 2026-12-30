import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "Profile",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.red.shade100),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Color(0xFFFFEBEE),
                  child: Text(
                    "JP",
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Jay Pradhan",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text("jay.pradhan@example.com"),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            "About me",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          _ProfileInfoRow(
            icon: Icons.work_outline_rounded,
            label: "Occupation",
            value: "Product designer",
          ),
          _ProfileInfoRow(
            icon: Icons.location_on_outlined,
            label: "Preferred area",
            value: "Kathmandu Valley",
          ),
          _ProfileInfoRow(
            icon: Icons.calendar_month_outlined,
            label: "Move-in date",
            value: "2083 Jestha 1",
          ),
          const SizedBox(height: 18),
          const Text(
            "Preferences",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _PreferenceChip(label: "Non-smoker"),
              _PreferenceChip(label: "Keeps shared spaces tidy"),
              _PreferenceChip(label: "Has a cat"),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProfileInfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _ProfileInfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Colors.red),
      title: Text(label, style: TextStyle(color: Colors.grey.shade600)),
      subtitle: Text(
        value,
        style: const TextStyle(
          color: Color(0xFF252525),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _PreferenceChip extends StatelessWidget {
  final String label;

  const _PreferenceChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      side: BorderSide(color: Colors.red.shade100),
      backgroundColor: Colors.red.shade50,
    );
  }
}
