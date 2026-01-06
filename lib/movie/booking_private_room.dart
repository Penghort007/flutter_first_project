import 'package:flutter/material.dart';
import 'payment_screen.dart';

class BookingPrivateRoom extends StatefulWidget {
  const BookingPrivateRoom({super.key});

  @override
  State<BookingPrivateRoom> createState() => _BookingPrivateRoomState();
}

class _BookingPrivateRoomState extends State<BookingPrivateRoom> {
  List<bool> selectedRooms = [];

  @override
  void initState() {
    super.initState();
    selectedRooms = List.generate(30, (_) => false);
  }

  int get selectedCount =>
      selectedRooms.where((element) => element).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking Private Room'),
        centerTitle: true,
      ),

      /// 🔽 BUTTON BOOK
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: selectedCount == 0
              ? null
              : () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PaymentScreen(
                  roomCount: selectedCount,
                ),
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
          child: Text(
            'Book Room ($selectedCount)',
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: selectedRooms.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 5,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.8,
          ),
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedRooms[index] = !selectedRooms[index];
                });
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: selectedRooms[index]
                        ? Colors.green
                        : Colors.grey.shade300,
                    width: 1.5,
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.meeting_room,
                        size: 36,
                        color: selectedRooms[index]
                            ? Colors.green
                            : Colors.grey,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        (index + 1).toString().padLeft(3, '0'),
                        style: TextStyle(
                          fontWeight: selectedRooms[index]
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: selectedRooms[index]
                              ? Colors.green
                              : Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
