import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:meal_app/screens/categories_screen.dart';

class MealApp extends StatelessWidget{
  const MealApp({super.key});
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title:'Meal App',
      debugShowCheckedModeBanner: false,
      home: CategoriesScreen(),
      theme:ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 246, 155, 27),),
      scaffoldBackgroundColor: const Color.fromARGB(255, 255, 248, 240) , 
      textTheme: GoogleFonts.latoTextTheme(),
      ),

    );
  }
}