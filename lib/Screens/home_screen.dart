import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:fuddy/Screens/product_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var foodList;
  bool isLoading = true;
  void getFoodList() async {
    try {
      var response = await Dio().get(
        'https://the-mexican-food-db.p.rapidapi.com/',
        options: Options(
          headers: {
            "x-rapidapi-host": "the-mexican-food-db.p.rapidapi.com",
            "x-rapidapi-key":
                "37cb816549msh433e76b53d9581cp10a368jsn9f35ff9e7cfd",
          },
        ),
      );
      print(response);
      if (response.statusCode == 200) {
        setState(() {
          foodList = response.data;
          isLoading = false;
        });
      } else {
        print(response);
      }
    } catch (e) {
      print(e);
    }
  }

  int currentIndex = 0;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getFoodList();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      bottomNavigationBar: _bottomNav(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: isLoading
              ? Center(child: CircularProgressIndicator())
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _header(),
                    _offerCard(),
                    _indicator(),
                    _searchBar(),
                    _categories(),
                    _popularMenu(),
                  ],
                ),
        ),
      ),
    );
  }

  // ================= HEADER =================
  Widget _header() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          const CircleAvatar(radius: 22),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Your Location",
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              SizedBox(height: 4),
              Row(
                children: [
                  Icon(Icons.location_on, size: 16, color: Colors.orange),
                  SizedBox(width: 4),
                  Text(
                    "Jl. Kampung Melon No. 32",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ],
          ),
          const Spacer(),
          const CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.notifications_none),
          ),
        ],
      ),
    );
  }

  // ================= OFFER CARD =================
  Widget _offerCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 160,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(
            colors: [Color(0xFFFF7A18), Color(0xFFFFB347)],
          ),
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Special Offer\nfor March",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "We are here with the best\nfood in town.",
                    style: TextStyle(color: Colors.white70),
                  ),
                  const Spacer(),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text("Buy Now"),
                  ),
                ],
              ),
            ),
            Positioned(
              right: -10,
              bottom: 0,
              child: Image.network(foodList[0]['image'], height: 140),
            ),
          ],
        ),
      ),
    );
  }

  // ================= DOT INDICATOR =================
  Widget _indicator() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [_dot(true), _dot(false), _dot(false)],
      ),
    );
  }

  Widget _dot(bool active) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: active ? 10 : 6,
      height: 6,
      decoration: BoxDecoration(
        color: active ? Colors.orange : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }

  // ================= SEARCH BAR =================
  Widget _searchBar() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: const [
            Icon(Icons.search, color: Colors.grey),
            SizedBox(width: 8),
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: "What do you want to eat?",
                  border: InputBorder.none,
                ),
              ),
            ),
            Icon(Icons.tune, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  // ================= CATEGORIES =================
  Widget _categories() {
    final items = [
      {"name": "Chicken", "icon": Icons.restaurant},
      {"name": "Burger", "icon": Icons.lunch_dining},
      {"name": "Pizza", "icon": Icons.local_pizza},
      {"name": "Bakery", "icon": Icons.cake},
    ];

    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: items.length,
        itemBuilder: (_, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.orange.shade100,
                  child: Icon(
                    items[index]["icon"] as IconData,
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(height: 8),
                Text(items[index]["name"] as String),
              ],
            ),
          );
        },
      ),
    );
  }

  // ================= POPULAR MENU =================
  Widget _popularMenu() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Text(
                "Popular Menu",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Spacer(),
              Text("See All", style: TextStyle(color: Colors.orange)),
            ],
          ),
          const SizedBox(height: 16),

          ListView.builder(
            itemCount: foodList.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              final item = foodList[index];
              return _menuCard(
                item["title"]!,
                item["image"]!,
                () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ProductDetailScreen(),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _menuCard(
    String name,
    String rating,
    VoidCallback onPressed,
  ) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Image.network(
              rating,
              height: 60,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.orange, size: 14),
                      const SizedBox(width: 4),
                      Text(name),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              children: [
                Text(
                rating  ,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(height: 8),
                CircleAvatar(
                  radius: 14,
                  backgroundColor: Colors.orange,
                  child: const Icon(Icons.add, color: Colors.white, size: 16),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ================= BOTTOM NAV =================
  Widget _bottomNav() {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (i) => setState(() => currentIndex = i),
      selectedItemColor: Colors.orange,
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
        BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
      ],
    );
  }
}
