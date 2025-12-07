import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class EntryDetailScreen extends StatelessWidget {

  final Map<String, dynamic> memory;

  const EntryDetailScreen({super.key, required this.memory});

  @override
  Widget build(BuildContext context) {

    final String title = memory['title'] ?? 'No Title';
    final String body = memory['body'] ?? 'No body content.';
    final String? imageUrl = memory['imageUrl'];
    final Timestamp timestamp = memory['timestamp'] as Timestamp;


    final String formattedDate = DateFormat('MMMM d, yyyy').format(timestamp.toDate());

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[

            Text(
              formattedDate,
              style: TextStyle(
                fontSize: 16,
                color: Theme.of(context).primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),

            if (imageUrl != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 24.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.0),
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                              : null,
                        ),
                      );
                    },
                  ),
                ),
              ),


            Text(
              body,
              style: const TextStyle(fontSize: 18, height: 1.5),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}