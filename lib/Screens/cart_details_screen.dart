import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class OderDeatils extends StatefulWidget {
  const OderDeatils({super.key});

  @override
  State<OderDeatils> createState() => _OderDeatilsState();
}

class _OderDeatilsState extends State<OderDeatils> {
  final List<Map<String, dynamic>> items = [
    {
      "title": "Chicken Burger",
      "subtitle": "Burger Factory LTD",
      "price": 20,
      "image": "https://images.unsplash.com/photo-1550547660-d9450f859349",
    },
    {
      "title": "Onion Pizza",
      "subtitle": "Pizza Palace",
      "price": 15,
      "image": "https://images.unsplash.com/photo-1550547660-d9450f859349",
    },
    {
      "title": "Spicy Shawarma",
      "subtitle": "Hot Cool Spot",
      "price": 10,
      "image": "https://images.unsplash.com/photo-1601050690597-df0568f70950",
    },
    {
      "title": "Spicy Shawarma",
      "subtitle": "Hot Cool Spot",
      "price": 15,
      "image": "https://images.unsplash.com/photo-1601050690597-df0568f70950",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        centerTitle: true,
        title: const Text("order track", style: TextStyle(color: Colors.black)),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.more_vert, color: Colors.black),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return _orderItemCard(item);
              },
            ),
          ),
          const Divider(),
          _priceSection(),
          _orderButton(),
        ],
      ),
    );
  }

  Widget _orderItemCard(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.blueAccent),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              item["image"],
              width: 70,
              height: 70,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item["title"],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item["subtitle"],
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 8),
                Text(
                  "\$ ${item["price"]}",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              _qtyButton(Icons.remove),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 6),
                child: Text("1", style: TextStyle(fontSize: 16)),
              ),
              _qtyButton(Icons.add),
            ],
          ),
        ],
      ),
    );
  }

  Widget _qtyButton(IconData icon) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: Colors.orange.shade100,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Icon(icon, size: 18, color: Colors.orange),
    );
  }

  Widget _priceSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        children: const [
          _priceRow("Sub-Total", "100 \$"),
          _priceRow("Delivery Charge", "10 \$"),
          _priceRow("Discount", "10 \$"),
          Divider(),
          _priceRow("Total", "110 \$", isTotal: true),
        ],
      ),
    );
  }

  Widget _orderButton() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () {},
          child: const Text("Place My Order", style: TextStyle(fontSize: 18)),
        ),
      ),
    );
  }
}

class _priceRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isTotal;

  const _priceRow(this.label, this.value, {this.isTotal = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 18 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 18 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
