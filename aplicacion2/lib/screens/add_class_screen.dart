import 'dart:io' show File;
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddClassScreen extends StatefulWidget {
  const AddClassScreen({super.key});

  @override
  State<AddClassScreen> createState() => _AddClassScreenState();
}

class _AddClassScreenState extends State<AddClassScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController centerController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  final TextEditingController scheduleController = TextEditingController();

  File? _selectedImage;        // Solo Android/iOS
  Uint8List? _imageBytes;      // Para Web
  bool isLoading = false;

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final XFile? picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked == null) return;

    if (kIsWeb) {
      final bytes = await picked.readAsBytes();
      setState(() => _imageBytes = bytes);
    } else {
      setState(() => _selectedImage = File(picked.path));
    }
  }

  // -------------------------------------------
  // SUBIR IMAGEN A STORAGE y devolver SOLO PATH
  // -------------------------------------------
  Future<String?> uploadImage() async {
    try {
      final String fileName =
          "classes/${DateTime.now().millisecondsSinceEpoch}.jpg";

      final ref = FirebaseStorage.instance.ref().child(fileName);

      UploadTask uploadTask;

      if (kIsWeb) {
        uploadTask = ref.putData(_imageBytes!);
      } else {
        uploadTask = ref.putFile(_selectedImage!);
      }

      await uploadTask;

      return fileName; // <-- SOLO path
    } catch (e) {
      debugPrint("Error subiendo imagen: $e");
      return null;
    }
  }

  // -------------------------------------------
  // GUARDAR CLASE (solo path)
  // -------------------------------------------
  Future<void> saveClass() async {
    if (nameController.text.isEmpty || centerController.text.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Faltan campos")));
      return;
    }

    setState(() => isLoading = true);

    String? imagePath;

    if (_selectedImage != null || _imageBytes != null) {
      imagePath = await uploadImage();
    }

    await FirebaseFirestore.instance.collection("classes").add({
      "name": nameController.text,
      "centro": centerController.text,
      "description": descController.text,
      "schedule": scheduleController.text,
      "imagePath": imagePath,  // <-- SOLO path
      "createdAt": DateTime.now(),
    });

    setState(() => isLoading = false);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Agregar Clase")),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: nameController,
            decoration: const InputDecoration(labelText: "Nombre de la clase"),
          ),
          const SizedBox(height: 12),

          TextField(
            controller: centerController,
            decoration: const InputDecoration(labelText: "Centro"),
          ),
          const SizedBox(height: 12),

          TextField(
            controller: descController,
            decoration: const InputDecoration(labelText: "Descripción"),
          ),
          const SizedBox(height: 12),

          TextField(
            controller: scheduleController,
            decoration: const InputDecoration(labelText: "Horario"),
          ),
          const SizedBox(height: 20),

          InkWell(
            onTap: pickImage,
            child: Container(
              height: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey),
              ),
              child: _imageBytes != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.memory(_imageBytes!, fit: BoxFit.cover))
                  : _selectedImage != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.file(_selectedImage!, fit: BoxFit.cover))
                      : const Center(
                          child: Text("Toca para seleccionar una imagen"),
                        ),
            ),
          ),

          const SizedBox(height: 25),

          isLoading
              ? const Center(child: CircularProgressIndicator())
              : ElevatedButton.icon(
                  icon: const Icon(Icons.save),
                  label: const Text("Guardar Clase"),
                  onPressed: saveClass,
                ),
        ],
      ),
    );
  }
}
