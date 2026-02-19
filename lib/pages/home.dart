import 'package:flutter/material.dart';
import 'package:barber_app/pages/detail_page.dart';
import 'package:barber_app/pages/profile.dart';
import 'package:barber_app/services/widget_support.dart';
import 'package:barber_app/pages/custom_bottom_nav.dart';
import 'package:barber_app/pages/booking.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late PageController _pageController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });

    if (index == 1) {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => const BookingPage()));
    } else if (index == 2) {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => const ProfilePage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff2c3925),
      body: GestureDetector(
        onHorizontalDragEnd: (details) {
          // Swipe left → next, Swipe right → previous
          if (details.primaryVelocity! < 0) {
            // left swipe → go next
            _onPageChanged(_currentIndex + 1);
          } else if (details.primaryVelocity! > 0) {
            // right swipe → go back
            if (_currentIndex > 0) {
              _onPageChanged(_currentIndex - 1);
            }
          }
        },
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Container(
            margin: const EdgeInsets.only(top: 40.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Greeting Section
                Padding(
                  padding: const EdgeInsets.only(left: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "GOOD MORNING",
                        style: TextStyle(
                          color: Color(0xfffdece7),
                          fontSize: 22.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        "ALBERT",
                        style: TextStyle(
                          color: Color(0xfffdece7),
                          fontSize: 38.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.4,
                        child: Divider(
                          color: Color(0xfffdece7),
                          thickness: 4.0,
                        ),
                      ),
                      SizedBox(height: 8.0),
                      Text(
                        "Fresh fades, clean cuts.\nYour style, just one tap away.",
                        style: TextStyle(
                          color: Color.fromARGB(180, 255, 255, 255),
                          fontWeight: FontWeight.w500,
                          fontSize: 17.0,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 15.0),

                // Services Section
                Container(
                  width: MediaQuery.of(context).size.width,
                  decoration: const BoxDecoration(color: Color(0xfffdece7)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Divider(
                        color: Color(0xff2c3925),
                        thickness: 8.0,
                      ),
                      const SizedBox(height: 8.0),
                      Padding(
                        padding: const EdgeInsets.only(left: 20.0),
                        child: Text(
                          "SERVICES",
                          style: AppWidget.greenTextStyle(25.0),
                        ),
                      ),
                      const SizedBox(height: 15.0),

                      // Services List
                      _buildServiceTile("images/scissors.png", "HAIR CUT",
                          "Transform your style with a clean professional haircut.", 100),
                      _dividerLine(),
                      _buildServiceTile("images/razor.png", "SHAVING",
                          "Smooth and precise shave with a classic finish.", 60),
                      _dividerLine(),
                      _buildServiceTile("images/lotion.png", "CREAMBATH",
                          "Relaxing head massage with nourishing cream treatment.", 80),
                      _dividerLine(),
                      _buildServiceTile("images/hair-color.png", "HAIR COLORING",
                          "Add color to your life with our premium shades.", 120),
                      _dividerLine(),

                      const SizedBox(height: 20.0),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) => _onPageChanged(index),
      ),
    );
  }

  Widget _buildServiceTile(
      String imagePath, String title, String subtitle, int price) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                DetailPage(serviceName: title, imagePath: imagePath, price: price),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(left: 20.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: const Color(0xfffdece7),
                border: Border.all(color: const Color(0xff2c3925), width: 6.0),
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
                  fit: BoxFit.cover,
                  color: const Color(0xfffdece7),
                ),
              ),
            ),
            const SizedBox(width: 18.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppWidget.greenTextStyle(23.0)),
                  const SizedBox(height: 8.0),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Color(0xff2c3925),
                      fontWeight: FontWeight.w500,
                      fontSize: 12.0,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dividerLine() {
    return const Padding(
      padding: EdgeInsets.only(left: 20.0, right: 20.0, top: 8.0),
      child: Divider(
        color: Color(0xff2c3925),
        thickness: 3.5,
      ),
    );
  }
}
