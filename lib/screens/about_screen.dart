import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFFD81B60);
    const Color backgroundStart = Color(0xFFFFEBEE);
    const Color backgroundEnd = Color(0xFFFCE4EC);

    return Scaffold(
      appBar: AppBar(
        title: const Text('ກ່ຽວກັບແອັບ'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [backgroundStart, backgroundEnd],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.95),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.pink.shade100.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Center(
                  child: Text(
                    'ແອັບ My Note',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                ),
                SizedBox(height: 24),
                Text('📱 Version: 1.0.0', style: TextStyle(fontSize: 16)),
                SizedBox(height: 16),
                Text(
                  '📝ແອັບນີ້ຖືກພັດທະນາໂດຍນັກສຶກສາເພື່ອຈັດການບັນທຶກຂໍ້ມູນສ່ວນຕົວ. '
                  'ທ່ານສາມາດເພີ່ມ, ແກ້ໄຂ, ລຶບ ແລະເບິ່ງບັນທຶກໂດຍໃຊ້ Firebase ເພື່ອເກັບຮັກສາພວກມັນໄວ້ຢ່າງປອດໄພ.',
                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(height: 16),
                Text(
                  '👨‍💻 ຜູ້ພັດທະນາ: ชื่อของคุณ / กลุ่มของคุณ',
                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(height: 16),
                Text(
                  '📧 ຕິດຕໍ່: example@email.com',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
