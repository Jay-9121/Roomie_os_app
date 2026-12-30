import 'package:flutter/material.dart';

class RoomsPage extends StatelessWidget {
  const RoomsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          Text(
            "Rooms",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
          ),
          SizedBox(height: 4),
          Text("A few places you might like"),
          SizedBox(height: 20),
          _RoomCard(
            title: "Sunny room in Brooklyn",
            location: "Brooklyn, NY",
            details: "Private room · Furnished · Available now",
            price: "\$950",
            icon: Icons.wb_sunny_outlined,
          ),
          SizedBox(height: 14),
          _RoomCard(
            title: "Quiet room near downtown",
            location: "Queens, NY",
            details: "Shared apartment · Utilities included",
            price: "\$820",
            icon: Icons.apartment_rounded,
          ),
          SizedBox(height: 14),
          _RoomCard(
            title: "Bright room with a balcony",
            location: "Jersey City, NJ",
            details: "Private room · Pet friendly",
            price: "\$1,100",
            icon: Icons.balcony_rounded,
          ),
        ],
      ),
    );
  }
}

class _RoomCard extends StatelessWidget {
  final String title;
  final String location;
  final String details;
  final String price;
  final IconData icon;

  const _RoomCard({
    required this.title,
    required this.location,
    required this.details,
    required this.price,
    required this.icon,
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
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(icon, color: Colors.red),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Icon(Icons.favorite_border_rounded, color: Colors.red),
            ],
          ),
          const SizedBox(height: 12),
          Text(location, style: TextStyle(color: Colors.grey.shade700)),
          const SizedBox(height: 4),
          Text(details, style: TextStyle(color: Colors.grey.shade600)),
          const SizedBox(height: 12),
          Text(
            "$price / month",
            style: const TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
