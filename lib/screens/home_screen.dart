import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';  // เพิ่ม import นี้
import 'package:my_note/routes.dart';
import 'package:my_note/screens/edit_note_screen.dart';
import 'package:my_note/screens/view_note_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<void> _localeInitialization;

  @override
  void initState() {
    super.initState();
    _localeInitialization = initializeDateFormatting('lo_LO'); // รอโหลด locale ภาษาไทย
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _localeInitialization,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          // กำลังโหลดข้อมูล locale
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // โหลด locale เสร็จแล้ว สร้าง UI ปกติได้เลย
        return _buildMainContent(context);
      },
    );
  }

  Widget _buildMainContent(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    if (uid == null) {
      return const Scaffold(
        body: Center(child: Text("ຍັງບໍ່ໄດ້ເຂົ້າສູ່ລະບົບ")),
      );
    }

    final notesRef = FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('notes');

    const Color primaryColor = Color(0xFFD81B60);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Note'),
        automaticallyImplyLeading: false,
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.profile);
            },
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: notesRef.orderBy('createdAt', descending: true).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('ເກີດຂໍ້ຜິດພາດ', style: TextStyle(fontSize: 16)));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return const Center(
              child: Text('ຍັງບໍ່ມີຂໍ້ມູນ', style: TextStyle(fontSize: 16)),
            );
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final data = docs[index].data() as Map<String, dynamic>;
              final docId = docs[index].id;

              final title = data['title'] ?? 'ບໍ່ມີຊື່';
              final content = data['content'] ?? '';
              final timestamp = data['createdAt'];
              DateTime? createdAt;
              String formattedDate = 'ບໍ່ມີຂໍ້ມູນເວລາ';

              if (timestamp != null && timestamp is Timestamp) {
                createdAt = timestamp.toDate();
                formattedDate = DateFormat('d MMM yyyy • HH:mm', 'lo').format(createdAt);
              }

              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: LinearGradient(
                    colors: [Colors.pink.shade50, Colors.white],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.pink.shade100.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  leading: CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.pink.shade200,
                    child: const Icon(Icons.notes, color: Colors.white),
                  ),
                  title: Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  subtitle: Text(formattedDate),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ViewNoteScreen(
                          title: title,
                          content: content,
                          createdAt: createdAt,
                        ),
                      ),
                    );
                  },
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: primaryColor),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => EditNoteScreen(
                                noteId: docId,
                                initialTitle: title,
                                initialContent: content,
                              ),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          final confirm = await showDialog<bool>(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: const Text('ລືບຂໍ້ມູນ'),
                              content: const Text('ເຈົ້າຕ້ອງການລົບຂໍ້ມູນນີ້ຈີງ ຫຼື ບໍ່?'),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(ctx, false),
                                  child: const Text('ຍົກເລີກ'),
                                ),
                                TextButton(
                                  onPressed: () => Navigator.pop(ctx, true),
                                  child: const Text('ລືບ'),
                                ),
                              ],
                            ),
                          );

                          if (confirm == true) {
                            await notesRef.doc(docId).delete();
                          }
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.addNote);
        },
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}
