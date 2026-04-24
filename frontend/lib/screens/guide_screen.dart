import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("How to export WhatsApp chat"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStep(Icons.phone_android, "Open WhatsApp"),
            _buildStep(Icons.chat_bubble_outline, "Open the specific chat you want to import"),
            _buildStep(Icons.more_vert, "Tap 3 dots (Menu) → More → Export chat"),
            _buildStep(Icons.attachment_outlined, "Choose 'Without media'"),
            _buildStep(Icons.upload_file, "Save the .txt file and upload it here"),
          ],
        ),
      ),
    );
  }

  Widget _buildStep(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.lighterBlue,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: AppTheme.cyanAccent),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(
                text,
                style: const TextStyle(fontSize: 16, height: 1.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
