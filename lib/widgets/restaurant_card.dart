import 'package:flutter/material.dart';
class RestaurantCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String tags;
  final double rating;
  final String isFree;
  final String time;

  const RestaurantCard({
    super.key,
    required this.imageUrl,
    required this.name,
    this.tags="Healthy · Vegan · Salad",
    required this.rating,
     this.isFree="Free",
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius:
            const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.asset(imageUrl,
                height: 140, width: double.infinity, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(tags,
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.orange, size: 16),
                    const SizedBox(width: 4),
                    Text(rating.toString(),style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),

                    const SizedBox(width: 12),

                    const Icon(Icons.delivery_dining, color: Colors.orange, size: 16),
                    const SizedBox(width: 4),
                    Text(isFree,style: TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),

                    const SizedBox(width: 12),

                    const Icon(Icons.access_time, color: Colors.orange, size: 16),
                    const SizedBox(width: 4),
                    Text(time, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}