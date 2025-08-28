import 'package:flutter/material.dart';
import 'pages/splash_page.dart'; 

void main() {
  runApp(const MyApp()); 
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ฟังใจ', 
      debugShowCheckedModeBanner: false, 
      
      theme: ThemeData(
        primarySwatch: Colors.blue, // สามารถเปลี่ยนเป็นสีอื่นได้ เช่น Colors.green
        fontFamily: 'Sarabun', 
        scaffoldBackgroundColor: Color(0xFFF5F5DC), // all color bg
        appBarTheme: AppBarTheme( 
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Colors.black, // สีของตัวอักษรและไอคอนบน AppBar
        ),
      ),
      
      home: SplashPage(),
    );
  }
}