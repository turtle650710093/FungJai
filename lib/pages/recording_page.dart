import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';
import 'package:fungjai_app/pages/result_page.dart'; 
import 'package:fungjai_app/services/emotion_classifier_service.dart'; 

class RecordingPage extends StatefulWidget {
  const RecordingPage({super.key});

  @override
  State<RecordingPage> createState() => _RecordingPageState();
}

class _RecordingPageState extends State<RecordingPage> {
  bool _isRecording = false;
  final AudioRecorder _audioRecorder = AudioRecorder();
  final EmotionClassifierService _classifier = EmotionClassifierService();
  String? _audioPath;

  @override
  void dispose() {
    _audioRecorder.dispose();
    super.dispose();
  }

  Future<void> _toggleRecording() async {
    if (_isRecording) {
      await _stopRecording();
    } else {
      await _startRecording();
    }
  }

  Future<void> _startRecording() async {
    final status = await Permission.microphone.request();
    if (status != PermissionStatus.granted) {
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('กรุณาอนุญาตให้แอปเข้าถึงไมโครโฟน')),
      );
      return;
    }

    try {
      final Directory tempDir = await getTemporaryDirectory();
      final String filePath = '${tempDir.path}/recording.wav';

      await _audioRecorder.start(const RecordConfig(encoder: AudioEncoder.wav), path: filePath);
      setState(() {
        _isRecording = true;
      });
    } catch (e) {
      print('Error starting recording: $e');
    }
  }

  Future<void> _stopRecording() async {
    try {
      final path = await _audioRecorder.stop();
      setState(() {
        _isRecording = false;
        _audioPath = path;
      });

      if (_audioPath != null) {
        _analyzeEmotion();
      }
    } catch (e) {
      print('Error stopping recording: $e');
    }
  }

  void _analyzeEmotion() async {
    // แสดง dialog "กำลังวิเคราะห์..."
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text("กำลังวิเคราะห์อารมณ์...", style: TextStyle(color: Colors.white, fontSize: 16, decoration: TextDecoration.none)),
          ],
        ),
      ),
    );

    // เรียก service เพื่อทำนายผล
    final results = await _classifier.predict(_audioPath!);

    // ปิด dialog
    // ignore: use_build_context_synchronously
    Navigator.of(context).pop();

    // ไปยังหน้าแสดงผล
    // ignore: use_build_context_synchronously
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultPage(results: results),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('บันทึกความรู้สึก')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "วันนี้มีเรื่องอะไรอยากเล่าให้เราฟังไหม?",
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            GestureDetector(
              onTap: _toggleRecording,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: _isRecording ? Colors.red.shade400 : Colors.blue.shade400,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(
                  _isRecording ? Icons.stop : Icons.mic,
                  color: Colors.white,
                  size: 60,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              _isRecording ? 'กำลังบันทึก...' : 'แตะเพื่อเริ่มบันทึก',
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}