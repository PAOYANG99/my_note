import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ViewNoteScreen extends StatelessWidget {
  final String title;
  final String content;
  final DateTime? createdAt; // ✅ เพิ่มวันที่

  const ViewNoteScreen({
    super.key,
    required this.title,
    required this.content,
    this.createdAt,
  });

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFFD81B60);
    const Color backgroundStart = Color(0xFFFFEBEE);
    const Color backgroundEnd = Color(0xFFFCE4EC);

    String formattedDate = '';
    if (createdAt != null) {
      formattedDate = DateFormat('d MMMM yyyy ເວລາ HH:mm', 'lo').format(createdAt!);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('ເບິ່ງຂໍ້ມູນ'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [backgroundStart, backgroundEnd],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
              const SizedBox(height: 8),
              if (formattedDate.isNotEmpty)
                Text(
                  'ສ້າງເມື່ອ $formattedDate',
                  style: const TextStyle(fontSize: 13, color: Colors.grey),
                ),
              const Divider(height: 32, color: Colors.grey),
              Text(
                content,
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
