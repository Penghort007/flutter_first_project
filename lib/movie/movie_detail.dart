import 'package:flutter/material.dart';

import '../widget/primary_button_widget.dart';
import 'booking_private_room.dart';

class MovieDetail extends StatelessWidget {

  const MovieDetail({super.key, required this.imageUrl});
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          /// 🔹 Background Image
          Image(
            image: Image.asset('assets/image/back_movie.jpg').image,
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
          ),
          SizedBox(
            height: 320,
            width: double.infinity,
            child: Image.network(imageUrl, fit: BoxFit.cover),
          ),

          /// 🔹 Gradient Overlay
          Container(
            height: 320,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.2),
                  Colors.black.withOpacity(0.8),
                ],
              ),
            ),
          ),

          /// 🔹 AppBar
          SafeArea(
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),

          /// 🔹 Content
          Positioned.fill(
            top: 200,

            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Movie Title
                  const Center(
                    child: Text(
                      'Movie Title',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  /// Info Row
                  const Center(
                    child: Row(
                      children: [
                        _InfoChip(icon: Icons.access_time, label: '2h 05m'),
                        SizedBox(width: 10),
                        _InfoChip(icon: Icons.high_quality, label: 'HD'),
                        SizedBox(width: 10),
                        _InfoChip(icon: Icons.star, label: '4.8'),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// Description
                  const Center(
                    child: Text(
                      'Enjoy a private cinema experience with premium comfort '
                      'and high-quality sound system. Perfect for couples, '
                      'friends, or family.',
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey,
                        height: 1.5,
                      ),
                    ),
                  ),

                  const Spacer(),

                  /// Book Button
                  PrimaryButtonWidget(
                    buttonLabel: 'Booking Private Room',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const BookingPrivateRoom(),
                        ),
                      );
                    },
                  ),

                ],
              ),
            ),
          ),
          Positioned(
            top: 120,
            left: 20,
            right: 20,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                /// 🎞 Poster (Left)
                Container(
                  height: 140,
                  width: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                    image: DecorationImage(
                      image: NetworkImage(imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(width: 16),

                /// 🎬 Movie Title
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 🔹 Small Info Widget
class _InfoChip extends StatelessWidget {

  const _InfoChip({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }
}
