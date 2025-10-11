// lib/pages/profile.dart
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:barber_app/pages/home.dart';
import 'package:barber_app/pages/booking.dart';
import 'package:barber_app/pages/login.dart';
import 'package:barber_app/pages/custom_bottom_nav.dart';
import 'package:barber_app/services/auth.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final AuthMethods authMethods = AuthMethods();
  User? _user;

  @override
  void initState() {
    super.initState();
    // Load instantly from current user — no waiting
    _user = FirebaseAuth.instance.currentUser;
  }

  Future<void> _logout() async {
    await authMethods.SignOut();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LogIn()),
      (Route<dynamic> route) => false,
    );
  }

  Future<void> _deleteAccount() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text("Delete account"),
        content: const Text(
          "This will permanently delete your account. Continue?",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(c, true),
            child: const Text("Delete"),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      await authMethods.deleteuser();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Account deleted.")),
      );
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LogIn()),
        (Route<dynamic> route) => false,
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  Widget _infoRow({
    required IconData icon,
    required String title,
    required String value,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xff2c3925),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFF5EAD7),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: const Color(0xff2c3925)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Color(0xFFCCCCCC),
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final darkGreen = const Color(0xff2c3925);
    final userName = _user?.displayName ?? "Guest";
    final userEmail = _user?.email ?? "No Email";

    return Scaffold(
      backgroundColor: darkGreen,
      appBar: AppBar(
        backgroundColor: darkGreen,
        centerTitle: true,
        title: const Text(
          "PROFILE",
          style: TextStyle(
            color: Color(0xfffdece7),
            fontWeight: FontWeight.bold,
          ),
        ),
        elevation: 0,
      ),

      // 🔹 Swipe Navigation
      body: GestureDetector(
        onHorizontalDragEnd: (details) {
          if (details.primaryVelocity! > 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const BookingPage()),
            );
          } else if (details.primaryVelocity! < 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const Home()),
            );
          }
        },
        child: SafeArea(
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 20.0, vertical: 18.0),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: const BoxDecoration(
                    color: Color(0xfffdece7),
                    shape: BoxShape.circle,
                  ),
                  child: CircleAvatar(
                    radius: 44,
                    backgroundColor: const Color(0xfffdece7),
                    backgroundImage: const AssetImage("images/barber1.png"),
                    child: _user == null
                        ? const Icon(
                            Icons.person,
                            size: 40,
                            color: Color(0xff2c3925),
                          )
                        : null,
                  ),
                ),
                const SizedBox(height: 18),
                _infoRow(icon: Icons.person, title: "Name", value: userName),
                _infoRow(icon: Icons.email, title: "Email", value: userEmail),
                const SizedBox(height: 8),
                _infoRow(
                    icon: Icons.logout,
                    title: "LogOut",
                    value: "Sign out of your account",
                    onTap: _logout),
                _infoRow(
                    icon: Icons.delete_outline,
                    title: "Delete Account",
                    value: "Remove your account",
                    onTap: _deleteAccount),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: CustomBottomNav(
        currentIndex: 2,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (c) => const Home()),
            );
          } else if (index == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (c) => const BookingPage()),
            );
          }
        },
      ),
    );
  }
}
