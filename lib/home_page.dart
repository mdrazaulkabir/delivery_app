import 'package:delivery_app/image_linked/image_path.dart';
import 'package:delivery_app/widgets/cetegory_item.dart';
import 'package:delivery_app/widgets/header.dart';
import 'package:delivery_app/widgets/restaurant_card.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: Colors.black12,
                        child: Icon(Icons.menu, color: Colors.black),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "DELIVER TO",
                            style: TextStyle(
                                color: Colors.orange,
                                fontWeight: FontWeight.bold,
                                fontSize: 12),
                          ),
                          Text(
                            "Halal Lab office",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Stack(
                    children: [
                      const CircleAvatar(
                        backgroundColor: Colors.black,
                        child: Icon(Icons.shopping_bag_outlined,
                            color: Colors.white),
                      ),
                      Positioned(
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: const Text(
                            "2",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      )
                    ],
                  )
                ],
              ),

              const SizedBox(height: 20),
              const Text(
                "Hey Halal, Good Afternoon!",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black),
              ),

              const SizedBox(height: 16),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.search, color: Colors.grey),
                    SizedBox(width: 8),
                    Text(
                      "Search dishes, restaurants",
                      style: TextStyle(color: Colors.grey),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Categories
              Header( text1: 'All categories',),
              const SizedBox(height: 12),

              //categoryItem
              SizedBox(
                height: 60,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    CategoryItem(icon: Icons.local_fire_department,
                        label: "All",
                        isActive: true),
                    CategoryItem(icon: Icons.fastfood, label: "Hot Dog"),
                    CategoryItem(icon: Icons.lunch_dining, label: "Burger"),
                    CategoryItem(icon: Icons.local_pizza, label: "Pizza"),
                    CategoryItem(label: "Burger", icon: Icons.lunch_dining),
                    CategoryItem(label: "Fast Food", icon: Icons.fastfood_outlined),
                    CategoryItem(label: "Cake", icon: Icons.cake),
                  ],
                ),
              ),

              const SizedBox(height: 24),
              Header(text1: "Open Restaurants"),
              const SizedBox(height: 12),

              RestaurantCard(
                imageUrl: ImagePath.image1,
                name: "Rose Garden Restaurant",
                tags: "Burger · Chicken · Riche · Wings",
                rating: 4.7,
                time: "20 min",
              ),
              const SizedBox(height: 16),
              RestaurantCard(
                imageUrl: ImagePath.image2,
                name: "Green Bowl Cafe",
                tags: "Healthy · Vegan · Salad",
                rating: 4.5,
                time: "18 min",
              ),
              const SizedBox(height: 16),
              RestaurantCard(
                imageUrl: ImagePath.image3,
                name: "Green Bowl Cafe",
                tags: "Healthy · Vegan · Salad",
                rating: 4.5,
                time: "18 min",
              ),
            ],
          ),
        ),
      ),
    );
  }
}


