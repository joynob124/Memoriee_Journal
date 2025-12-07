import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'add_entry_screen.dart';
import 'entry_detail_screen.dart';
import 'package:memory_jar/services/auth_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void signOut() {
    AuthService().signOut();
  }

  @override
  Widget build(BuildContext context) {
    final String? currentUserId = AuthService().getCurrentUser()?.uid;

    if (currentUserId == null) {
      return const Scaffold(body: Center(child: Text("User ID not available.")));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Memory Jar'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: signOut,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),


      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('memories').where('userId', isEqualTo: currentUserId).orderBy('timestamp', descending: true)
            .snapshots(),

        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                'No memories yet! Tap + to add one.',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }


          final loadedMemories = snapshot.data!.docs;

          return ListView.builder(
            itemCount: loadedMemories.length,
            itemBuilder: (context, index) {
              final memory = loadedMemories[index].data() as Map<String, dynamic>;

              final DateTime date = (memory['timestamp'] as Timestamp).toDate();
              final String formattedDate = DateFormat('MMMM d, yyyy').format(date);

              return GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => EntryDetailScreen(memory: memory),
                    ),
                  );
                },
                child: Card(
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          memory['title'] ?? 'No Title',
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          formattedDate,
                          style: TextStyle(fontSize: 12, color: Theme.of(context).primaryColor),
                        ),
                        const SizedBox(height: 8),

                        if (memory['imageUrl'] != null)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8.0),
                              child: Image.network(
                                memory['imageUrl'],
                                fit: BoxFit.cover,
                                height: 200,
                              ),
                            ),
                          ),
                        Text(
                          memory['body'] ?? '',
                          style: const TextStyle(fontSize: 16),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),

                      ],
                    ),
                  ),
                ),
              );

            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const AddEntryScreen(),
            ),
          );
        },
        backgroundColor: Theme.of(context).primaryColor,
        child: const Icon(Icons.add_rounded, color: Colors.white),
      ),
    );
  }
}