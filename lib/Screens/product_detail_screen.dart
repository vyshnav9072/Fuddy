import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.orange,
      appBar: AppBar(
        backgroundColor: Colors.orange,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        title: const Text(
          "order track",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
        actions: const [
          Icon(Icons.more_horiz, color: Colors.black),
          SizedBox(width: 12),
        ],
      ),
      body: Stack(
        children: [
          /// 🔹 IMAGE CAROUSEL
          SizedBox(
            height: height * 0.45,
            child: CarouselSlider(
              items: [
                Image.asset(
                  "assets/images/add_to_cart_screen_first.png",
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
                Image.asset(
                  "assets/images/add_to_cart_screen_secont.jpg",
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
                Image.asset(
                  "assets/images/add_to_cart_screen_third.jpg",
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ],
              options: CarouselOptions(
                viewportFraction: 1,
                autoPlay: true,
                height: double.infinity,
                enlargeCenterPage: false,
              ),
            ),
          ),

          /// 🔹 WHITE BOTTOM SHEET
          Positioned(
            top: height * 0.40,
            left: 0,
            right: 0,
            child: Container(
              height: height,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// dots
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  /// title + price
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Chicken Burger",
                            style: TextStyle(
                                fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            "Promo Pack",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                      Text(
                        "\$15",
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  /// rating & orders
                  Row(
                    children: const [
                      Icon(Icons.star, color: Colors.orange, size: 18),
                      SizedBox(width: 4),
                      Text("4.8"),
                      SizedBox(width: 16),
                      Icon(Icons.shopping_bag_outlined, size: 18),
                      SizedBox(width: 4),
                      Text("2000+ Order"),
                    ],
                  ),

                  const SizedBox(height: 16),

                  /// description
                  const Text(
                    "Nutritionally balanced combination of protein, fiber and healthy fats. "
                        "Perfectly crispy chicken layered with fresh veggies and soft bun.",
                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 20),

                  /// ingredients
                  const Text(
                    "• Chicken\n• Tomato\n• Lettuce\n• Cheese",
                    style: TextStyle(height: 1.6),
                  ),

                  const Spacer(),

                  /// add to cart button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {},
                      child: const Text(
                        "Add to cart",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
