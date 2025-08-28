import 'dart:async';
import 'package:flutter/material.dart';
import 'result_page.dart'; // อย่าลืม import หน้าถัดไป

class AnalysisPage extends StatefulWidget {
  const AnalysisPage({Key? key}) : super(key: key);

  @override
  _AnalysisPageState createState() => _AnalysisPageState();
}

class _AnalysisPageState extends State<AnalysisPage> {

  @override
  void initState() {
    super.initState();
    // จำลองการวิเคราะห์ โดยการหน่วงเวลา 4 วินาที
    Timer(Duration(seconds: 4), () {
      // เมื่อครบเวลา ให้เปลี่ยนไปหน้า ResultPage
      // ใช้ pushReplacement เพื่อไม่ให้ผู้ใช้กดย้อนกลับมาหน้านี้ได้
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => ResultPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5DC),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // วงกลมหมุนๆ สำหรับบอกสถานะ Loading
            CircularProgressIndicator(
              strokeWidth: 5, // ความหนาของเส้น
            ),
            SizedBox(height: 30),
            Text(
              'กำลังวิเคราะห์ความรู้สึก...',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 10),
            Text(
              'กรุณารอสักครู่',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }
}