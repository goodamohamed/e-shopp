import 'package:e_commerce/Screens/login_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


void main() {
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
      debugShowCheckedModeBanner: false,
    title: "E-commerce App",
    theme: ThemeData(
      textTheme: GoogleFonts.aDLaMDisplayTextTheme().copyWith(
        displayLarge: GoogleFonts.aDLaMDisplay(
          fontSize: 30,
          fontWeight: FontWeight.w200,
          fontStyle: FontStyle.italic,
        ),
      ),
      primaryColor: Colors.lightBlue,
      visualDensity: VisualDensity.adaptivePlatformDensity,
    ),
      home: LoginScreen(),
    );
  }
}
