
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import 'package:barber_app/pages/home.dart';
import 'package:barber_app/pages/profile.dart';
import 'package:barber_app/pages/custom_bottom_nav.dart';

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final CollectionReference bookings =
      FirebaseFirestore.instance.collection('bookings');

  String? get userEmail => FirebaseAuth.instance.currentUser?.email;

  Future<void> deleteBooking(String id) async {
    await bookings.doc(id).delete();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Booking deleted successfully')),
    );
  }

  dynamic getSafeValue(Map<String, dynamic> data, List<String> keys,
      [String defaultValue = 'N/A']) {
    for (var key in keys) {
      if (data.containsKey(key) &&
          data[key] != null &&
          data[key].toString().isNotEmpty) {
        return data[key];
      }
    }
    return defaultValue;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragEnd: (details) {
        if (details.primaryVelocity != null) {
          if (details.primaryVelocity! > 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const Home()),
            );
          } else if (details.primaryVelocity! < 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const ProfilePage()),
            );
          }
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xff2c3925),
        appBar: AppBar(
          title: const Text("My Bookings"),
          centerTitle: true,
          backgroundColor: const Color(0xff2c3925),
          foregroundColor: const Color(0xfffdece7),
        ),
        body: userEmail == null
            ? const Center(
                child: Text(
                  "Please log in to view your bookings.",
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              )
            : Stack(
                children: [
                 
                  const Center(
                    child: Text(
                      "No bookings yet.\nTap 'Book a Service' to get started!",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white70, fontSize: 18),
                    ),
                  ),
               
                  StreamBuilder<QuerySnapshot>(
                    stream: bookings
                        .where('email', isEqualTo: userEmail)
                        .orderBy('timestamp', descending: true)
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) return const SizedBox.shrink();

                      final docs = snapshot.data!.docs;
                      if (docs.isEmpty) return const SizedBox.shrink();

                      return ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: docs.length,
                        itemBuilder: (context, index) {
                          final doc = docs[index];
                          final data = doc.data() as Map<String, dynamic>;

                          final service = getSafeValue(
                              data, ['service', 'serviceName'], 'Unknown');
                          final timestamp = getSafeValue(data, ['timestamp']);
                          final time =
                              getSafeValue(data, ['time', 'selectedTime'], 'N/A');
                          final price =
                              getSafeValue(data, ['price', 'amount'], 'N/A');

                          String date = 'N/A';
                          if (timestamp != 'N/A' && timestamp != null) {
                            try {
                              date = DateFormat('d MMM yyyy')
                                  .format((timestamp as Timestamp).toDate());
                            } catch (_) {}
                          }

                          String imagePath;
                          if (service.toString().toLowerCase().contains("hair")) {
                            imagePath = "images/scissors.png";
                          } else if (service
                              .toString()
                              .toLowerCase()
                              .contains("shav")) {
                            imagePath = "images/razor.png";
                          } else if (service
                              .toString()
                              .toLowerCase()
                              .contains("cream")) {
                            imagePath = "images/lotion.png";
                          } else if (service
                              .toString()
                              .toLowerCase()
                              .contains("color")) {
                            imagePath = "images/hair-color.png";
                          } else {
                            imagePath = "images/scissors.png";
                          }

                          return Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            decoration: BoxDecoration(
                              color: const Color(0xfffdece7),
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: const Color(0xff2c3925),
                                width: 5,
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(2),
                                    decoration: BoxDecoration(
                                      color: const Color(0xfffdece7),
                                      border: Border.all(
                                        color: const Color(0xff2c3925),
                                        width: 4,
                                      ),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Container(
                                      padding: const EdgeInsets.all(16.0),
                                      decoration: BoxDecoration(
                                        color: const Color(0xff2c3925),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Image.asset(
                                        imagePath,
                                        height: 48,
                                        width: 48,
                                        color: const Color(0xfffdece7),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 18),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          service.toString().toUpperCase(),
                                          style: const TextStyle(
                                            fontSize: 22,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xff2c3925),
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text("Date: $date",
                                            style: const TextStyle(
                                                fontSize: 16,
                                                color: Color(0xff2c3925))),
                                        const SizedBox(height: 4),
                                        Text("Time: $time",
                                            style: const TextStyle(
                                                fontSize: 16,
                                                color: Color(0xff2c3925))),
                                        const SizedBox(height: 4),
                                        Text("Price: $price",
                                            style: const TextStyle(
                                                fontSize: 16,
                                                color: Color(0xff2c3925))),
                                        const SizedBox(height: 12),
                                        Align(
                                          alignment: Alignment.centerRight,
                                          child: ElevatedButton.icon(
                                            onPressed: () => deleteBooking(doc.id),
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.redAccent,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                            ),
                                            icon: const Icon(Icons.delete,
                                                color: Colors.white, size: 18),
                                            label: const Text("Delete",
                                                style: TextStyle(color: Colors.white)),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
        bottomNavigationBar: CustomBottomNav(
          currentIndex: 1,
          onTap: (index) {
            if (index == 0) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Home()),
              );
            } else if (index == 2) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ProfilePage()),
              );
            }
          },
        ),
      ),
    );
  }
}
