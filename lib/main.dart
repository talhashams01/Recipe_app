import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

//import 'package:flutter_udemy_sec8/screens/categories.dart';
import 'package:recipe_app/screens/tabs.dart';
//import 'package:flutter_udemy_sec8/screens/meal_details_screen.dart';
//import 'package:flutter_udemy_sec8/data/dummy_data.dart';
//import 'package:flutter_udemy_sec8/screens/categories.dart';
//import 'package:flutter_udemy_sec8/screens/tabs.dart';
import 'package:google_fonts/google_fonts.dart';
//import 'package:flutter_udemy_sec8/models/meal.dart';

final theme = ThemeData(useMaterial3: true,
brightness: Brightness.dark,
colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 82, 143, 201)),
textTheme: GoogleFonts.latoTextTheme(),
);


void main() {
  
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const  MyApp({super.key,});
   
  @override
  Widget build(BuildContext context) {
    return  MaterialApp( 
      debugShowCheckedModeBanner: false,
     // theme: theme,
      home: const TabsScreen(),
      );
    
  }
}
