import 'package:barber_app/pages/home.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // for date formatting

class PaymentSuccessPage extends StatefulWidget {
  const PaymentSuccessPage({super.key});

  @override
  State<PaymentSuccessPage> createState() => _PaymentSuccessPageState();
}

class _PaymentSuccessPageState extends State<PaymentSuccessPage> {
  String? userName;
  String? userEmail;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  ///  Fetch user info from FirebaseAuth
  Future<void> _loadUserData() async {
    await FirebaseAuth.instance.currentUser?.reload();
    final user = FirebaseAuth.instance.currentUser;

    setState(() {
      userName = user?.displayName ?? "Not Provided";
      userEmail = user?.email ?? "Unknown User";
    });

    print(" Payment Page - User Name: $userName");

    // Save booking to Firestore after successful payment
    await _saveBookingToFirestore();
  }

  ///  Save booking info into Firestore
  Future<void> _saveBookingToFirestore() async {
    try {
      final now = DateTime.now();
      final formattedDate = DateFormat('dd-MMM-yyyy').format(now);
      final formattedTime = DateFormat('hh:mm a').format(now);

      await FirebaseFirestore.instance.collection('bookings').add({
        'userName': userName ?? "Guest",
        'userEmail': userEmail ?? "No Email",
        'service': 'Hair Cut',
        'price': 100,
        'date': formattedDate,
        'time': formattedTime,
        'createdAt': FieldValue.serverTimestamp(),
      });

      print(" Booking saved successfully in Firestore!");
    } catch (e) {
      print(" Error saving booking: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff2c3925),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 100),
              const SizedBox(height: 20),
              const Text(
                "Payment Successful!",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                "Your slot has been booked successfully.",
                style: TextStyle(color: Colors.white70, fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),

              //  User Info Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12)),
                child: Column(
                  children: [
                    Text("Name: ${userName ?? "Loading..."}",
                        style: const TextStyle(fontSize: 16)),
                    Text("Email: ${userEmail ?? "Loading..."}",
                        style: const TextStyle(fontSize: 16)),
                    const Text("Service: Hair Cut",
                        style: TextStyle(fontSize: 16)),
                    const Text("Amount: \$100 USD",
                        style: TextStyle(fontSize: 16)),
                  ],
                ),
              ),

              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
  context,
  MaterialPageRoute(builder: (context) => const Home()),
  (route) => false, // Remove all previous routes
);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade800,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("Go Home",
                    style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
