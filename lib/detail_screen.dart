import 'package:flutter/material.dart';
import 'food_model.dart';

class DetailScreen extends StatelessWidget {
  final Food food;

  const DetailScreen({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                food.image,
                height: 180,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              food.name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text("\$${food.price}"),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    const Icon(Icons.access_time),
                    Text("${food.time} min"),
                  ],
                ),
                Column(
                  children: [
                    const Icon(Icons.location_on),
                    Text("${food.distance} km"),
                  ],
                ),
                Column(
                  children: [
                    const Icon(Icons.star),
                    Text("${food.rating}"),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),
            const Text(
              "Description",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit...",
            ),
            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text("Checkout"),
              ),
            )
          ],
        ),
      ),
    );
  }
}