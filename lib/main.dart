import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_one/pages/login_page.dart';
import 'package:test_one/pages/register_page.dart';
import 'package:test_one/screens/add_sale_screen.dart';
import 'package:test_one/screens/add_vehicle_screen.dart';
import 'package:test_one/screens/dashboard_screen.dart';
import 'package:test_one/screens/sale_list_screen.dart';
import 'package:test_one/screens/vehicle_list_screen.dart';
import 'package:test_one/viewmodels/sale_view_model.dart';
import 'package:test_one/viewmodels/vehicle_view_model.dart';


void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => VehicleViewModel()),
        ChangeNotifierProvider(create: (_) => SaleViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Plezo',
      theme: ThemeData(
        primaryColor: const Color(0xFF5F368D),
        scaffoldBackgroundColor: Colors.grey[100],
        fontFamily: 'Roboto', // Clear, readable font
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF5F368D)),
          titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF5F368D)),
          bodyMedium: TextStyle(fontSize: 16, color: Colors.black87), // High contrast
          labelMedium: TextStyle(fontSize: 14, color: Colors.grey),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF5F368D),
            foregroundColor: Colors.white,
            textStyle: const TextStyle(fontSize: 16, fontFamily: 'Roboto'),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: const Color(0xFF5F368D),
            textStyle: const TextStyle(fontSize: 14, fontFamily: 'Roboto'),
          ),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          labelStyle: TextStyle(fontSize: 16, color: Colors.black87),
        ),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/dashboard': (context) => const DashboardScreen(),
        '/vehicles': (context) => const VehicleListScreen(),
        '/add-vehicle': (context) => const AddVehicleScreen(),
        '/sales': (context) => const SaleListScreen(),
        '/add-sale': (context) => const AddSaleScreen(),
      },
    );
  }
}