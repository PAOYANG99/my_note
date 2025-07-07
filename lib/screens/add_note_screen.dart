import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';


class AddNoteScreen extends StatefulWidget {
  const AddNoteScreen({super.key});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  bool _isLoading = false;
  String? _error;

  Future<void> _saveNote() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    final title = _titleController.text.trim();
    final content = _contentController.text.trim();

    if (title.isEmpty || content.isEmpty) {
      setState(() => _error = 'ກະລຸນາປ້ອນຂໍ້ມູນຫົວຂໍ້ ແລະ ເນື້ອໃນຂໍ້ມູນ');
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final notesRef = FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('notes');

      await notesRef.add({
        'title': title,
        'content': content,
        'createdAt': FieldValue.serverTimestamp(), // ✅ บันทึกเวลาลง Firestore
      });

      if (!mounted) return;
      Navigator.pop(context); // กลับไปหน้าก่อนหน้า
    } catch (e) {
      setState(() {
        _error = 'ບັນທຶກບໍ່ສຳເລັດ: ${e.toString()}';
      });
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFFD81B60); // ชมพู
    const Color backgroundStart = Color(0xFFFFEBEE);
    const Color backgroundEnd = Color(0xFFFCE4EC);

    return Scaffold(
      appBar: AppBar(
        title: const Text('ເພີ່ມຂໍ້ມູນ'),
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
            children: [
              TextField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: 'ຫົວຂໍ້',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _contentController,
                
                decoration: InputDecoration(
                  labelText: 'ເນື້ອໃນຂໍ້ມູນ',
                  alignLabelWithHint: true,
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                maxLines: 6,
              ),
              const SizedBox(height: 24),
              if (_error != null)
                Text(
                  _error!,
                  style: const TextStyle(color: Colors.red),
                  textAlign: TextAlign.center,
                ),
              const SizedBox(height: 12),
              _isLoading
                  ? const CircularProgressIndicator()
                  : SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _saveNote,
                      icon: const Icon(Icons.save),
                      label: const Text('ບັັນທຶກຂໍ້ມູນ'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
