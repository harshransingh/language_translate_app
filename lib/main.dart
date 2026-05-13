import 'package:flutter/material.dart';
import 'screens/registration_screen.dart';
import 'screens/home_screen.dart';
import 'screens/food_screen.dart';
import 'screens/location_screen.dart';
import 'screens/culture_screen.dart';
import 'screens/hotels_screen.dart';
import 'screens/famous_places_screen.dart';
import 'screens/nature_screen.dart';
import 'screens/market_screen.dart';
import 'screens/travel_types_screen.dart';
import 'screens/communication_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Travel Translator App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF850F8D)),
        useMaterial3: true,
      ),
      initialRoute: '/registration',
      routes: {
        '/registration': (context) => const RegistrationScreen(),
        '/home': (context) => HomeScreen(),
        '/communication': (context) => const CommunicationScreen(),
        '/food': (context) => const FoodScreen(),
        '/location': (context) => const LocationScreen(),
        '/culture': (context) => const CultureScreen(),
        '/hotels': (context) => const HotelsScreen(),
        '/famous_places': (context) => const FamousPlacesScreen(),
        '/nature': (context) => const NatureScreen(),
        '/market': (context) => const MarketScreen(),
        '/travel_types': (context) => const TravelTypesScreen(),
      },
    );
  }
}
