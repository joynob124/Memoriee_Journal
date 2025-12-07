import 'package:flutter/material.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:memory_jar/services/auth_service.dart';

class AddEntryScreen extends StatefulWidget {
  const AddEntryScreen({super.key});

  @override
  State<AddEntryScreen> createState() => _AddEntryScreenState();
}

class _AddEntryScreenState extends State<AddEntryScreen> {

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _bodyController = TextEditingController();

  final AuthService _authService = AuthService();

  File? _imageFile;
  Uint8List? _imageBytes;
  bool _isSaving = false;


  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      if (kIsWeb) {

        final bytes = await pickedFile.readAsBytes();
        setState(() {
          _imageBytes = bytes;
          _imageFile = null;
        });
      } else {

        setState(() {
          _imageFile = File(pickedFile.path);
          _imageBytes = null;
        });
      }
    }
  }

  Future<void> _saveEntry() async {
    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();

    if (title.isEmpty || body.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add a title and a memory!')),
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    final currentUser = _authService.getCurrentUser();
    if (currentUser == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error: User not logged in.')),
      );
      setState(() => _isSaving = false);
      return;
    }
    final String userId = currentUser.uid;

    try {
      String? imageUrl;

      if (_imageFile != null || _imageBytes != null) {

        final storageRef = FirebaseStorage.instance
            .ref()
            .child('memory_images')
            .child('${DateTime.now().toIso8601String()}.jpg');


        if (kIsWeb && _imageBytes != null) {

          await storageRef.putData(_imageBytes!);
        } else if (_imageFile != null) {
          await storageRef.putFile(_imageFile!);
        }

        imageUrl = await storageRef.getDownloadURL();
      }


      await FirebaseFirestore.instance.collection('memories').add({
        'title': title,
        'body': body,
        'imageUrl': imageUrl,
        'timestamp': Timestamp.now(),
        'userId': userId,
      });


      Navigator.of(context).pop();

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error saving memory: $e')),
      );
    } finally {
      setState(() {
        _isSaving = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Memory'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[

            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Title of Memory',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),


            TextField(
              controller: _bodyController,
              decoration: const InputDecoration(
                labelText: 'Your Beautiful Memory',
                border: OutlineInputBorder(),
              ),
              maxLines: 6,
              keyboardType: TextInputType.multiline,
            ),
            const SizedBox(height: 20),


            ElevatedButton.icon(
              onPressed: _pickImage,
              icon: const Icon(Icons.image),
              label: Text(_imageFile != null || _imageBytes != null ? 'Change Photo' : 'Add Photo (Optional)'),
            ),


            if (_imageFile != null)
              Padding(
                padding: const EdgeInsets.only(top: 16.0),

                child: Image.file(_imageFile!, height: 200, fit: BoxFit.cover),
              )
            else if (_imageBytes != null)
              Padding(
                padding: const EdgeInsets.only(top: 16.0),

                child: Image.memory(_imageBytes!, height: 200, fit: BoxFit.cover),
              ),


            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _isSaving ? null : _saveEntry,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Theme.of(context).primaryColor,
                foregroundColor: Colors.white,
              ),
              child: _isSaving
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text(
                'SAVE MEMORY',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}