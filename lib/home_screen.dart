import 'package:flutter/material.dart';
import 'food_model.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Food> foods = [
    Food(
      name: "Sandwich",
      image: "assets/sandwich.png",
      price: 150,
      rating: 4.5,
      time: 30,
      distance: 12,
    ),
    Food(
      name: "Kebab",
      image: "assets/kebab.png",
      price: 250,
      rating: 4.2,
      time: 25,
      distance: 8,
    ),
    Food(
      name: "Juice",
      image: "assets/juice.png",
      price: 80,
      rating: 4.0,
      time: 15,
      distance: 5,
    ),
    Food(
      name: "Egg Items",
      image: "assets/egg.png",
      price: 250,
      rating: 3.9,
      time: 20,
      distance: 10,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Enjoy Tasty Food"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: foods.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.8,
          ),
          itemBuilder: (context, index) {
            final food = foods[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailScreen(food: food),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("⭐ ${food.rating}"),
                    const SizedBox(height: 8),
                    Expanded(
                      child: Image.asset(food.image),
                    ),
                    Text(
                      food.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text("\$${food.price.toStringAsFixed(0)}"),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}