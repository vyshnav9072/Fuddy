import 'package:flutter/material.dart';

class PyamentMode extends StatefulWidget {
  const PyamentMode({super.key});

  @override
  State<PyamentMode> createState() => _PyamentModeState();
}

class _PyamentModeState extends State<PyamentMode> {
  String selectedPayment = 'paypal';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment'),
        centerTitle: true,
        leading: const BackButton(),
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),




          paymentTile(
            title: 'Google pay',
            value: 'googlepay',
            image:"assets/images/gpay_logo.png",
          ),

          paymentTile(
            title: 'Phone pay',
            value: 'phonepay',
            image: "assets/images/gpay_logo.png",
          ),

          paymentTile(
            title: 'Card',
            value: 'card',
            image: "assets/images/paypal_logo.png",
          ),

          const Spacer(),

          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {
                  debugPrint('Selected Payment: $selectedPayment');
                },
                child: const Text(
                  'Payment',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget paymentTile({
    required String title,
    required String value,
    required String image,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      height: 70,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const SizedBox(width: 12),
          Image.asset(image,fit: BoxFit.cover,),
          const SizedBox(width: 12),
          Text(
            title,
            style: const TextStyle(fontSize: 16),
          ),
          const Spacer(),
          Radio<String>(
            value: value,
            groupValue: selectedPayment,
            activeColor: Colors.deepOrange,
            onChanged: (val) {
              setState(() {
                selectedPayment = val!;
              });
            },
          ),
        ],
      ),
    );
  }
}

