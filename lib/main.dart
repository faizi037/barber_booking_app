import 'package:barber_app/pages/booking.dart';
import 'package:barber_app/pages/detail_page.dart';
import 'package:barber_app/pages/home.dart';
import 'package:barber_app/pages/login.dart';
import 'package:barber_app/pages/onboarding.dart';
import 'package:barber_app/pages/profile.dart';
import 'package:barber_app/pages/signup.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'services/constant.dart';
import 'package:barber_app/pages/onboarding.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  Stripe.publishableKey = "pk_test_51SBaSnFwG3h5YwDjwpPh0MkN02DSNb5BQcy8OVAVxfV5osVpYOByKG60BIrErXFkrd1MrDweUQwLBN2r635tG5Bz00ftLItwXR";
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Barber App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const Onboarding(),

      
      routes: {
        '/login': (context) => const LogIn(),
        '/signup': (context) => const SignUp(),
        '/home': (context) => const Home(),
        '/booking': (context) => const BookingPage(),
        
        '/onboarding': (context) => const Onboarding(),
        '/profile': (context) => ProfilePage(),
      },
    );
  }
}  