import 'package:flutter/material.dart';

class PaymentScreen extends StatelessWidget {

  const PaymentScreen({super.key, required this.roomCount});
  final int roomCount;

  @override
  Widget build(BuildContext context) {
    // const double price = 7.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.payment,
              size: 80,
              color: Colors.green,
            ),
            const SizedBox(height: 24),

            Text(
              'Private Room Booking',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 16),

            Text(
              'Rooms: $roomCount',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),

            const Text(
              r'Price: $7',
              style: TextStyle(fontSize: 16),
            ),

            const Divider(height: 32),

            const Text(
              r'Total: $7',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Spacer(),

            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Payment Successful!'),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Pay Now',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
