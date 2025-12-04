import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

class EditClassScreen extends StatefulWidget {
  final String classId;
  final String initialName;
  final String initialDescription;
  final String initialCentro;
  final String? initialImagePath; 

  const EditClassScreen({
    super.key,
    required this.classId,
    required this.initialName,
    required this.initialDescription,
    required this.initialCentro,
    this.initialImagePath,
  });

  @override
  State<EditClassScreen> createState() => _EditClassScreenState();
}

class _EditClassScreenState extends State<EditClassScreen> {
  late TextEditingController nameC;
  late TextEditingController descC;
  late TextEditingController centroC;

  File? newImageFile;
  Uint8List? newImageBytes;
  bool isUploading = false;

  @override
  void initState() {
    super.initState();
    nameC = TextEditingController(text: widget.initialName);
    descC = TextEditingController(text: widget.initialDescription);
    centroC = TextEditingController(text: widget.initialCentro);
  }

  Future<void> pickNewImage() async {
    final picker = ImagePicker();
    final XFile? picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return;

    if (kIsWeb) {
      final bytes = await picked.readAsBytes();
      setState(() => newImageBytes = bytes);
    } else {
      setState(() => newImageFile = File(picked.path));
    }
  }

  Future<String?> uploadImageAndGetPath() async {
    try {
      final String newPath = "classes/${DateTime.now().millisecondsSinceEpoch}.jpg";
      final ref = FirebaseStorage.instance.ref().child(newPath);
      UploadTask task;

      if (kIsWeb) {
        task = ref.putData(newImageBytes!);
      } else {
        task = ref.putFile(newImageFile!);
      }

      await task;
      return newPath;
    } catch (e) {
      debugPrint("Error subiendo imagen: $e");
      return null;
    }
  }

  Future<void> saveChanges() async {
    setState(() => isUploading = true);

    String? imagePath = widget.initialImagePath;

    if (newImageFile != null || newImageBytes != null) {
      final newPath = await uploadImageAndGetPath();
      if (newPath != null) {
        imagePath = newPath;
      }
    }

    await FirebaseFirestore.instance
        .collection("classes")
        .doc(widget.classId)
        .update({
      "name": nameC.text.trim(),
      "description": descC.text.trim(),
      "centro": centroC.text.trim(),
      "imagePath": imagePath,
    });

    setState(() => isUploading = false);
    if (!mounted) return;
    Navigator.pop(context);
  }

  Widget _buildImagePreview() {
    if (newImageBytes != null) {
      return Image.memory(newImageBytes!, fit: BoxFit.cover);
    }
    if (newImageFile != null) {
      return Image.file(newImageFile!, fit: BoxFit.cover);
    }
    if (widget.initialImagePath != null && widget.initialImagePath!.isNotEmpty) {
      return FutureBuilder<String>(
        future: FirebaseStorage.instance
            .ref(widget.initialImagePath!)
            .getDownloadURL(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return const Center(child: Text("Error al cargar imagen"));
          } else {
            return Image.network(snapshot.data!, fit: BoxFit.cover);
          }
        },
      );
    }
    return const Center(child: Text("Sin imagen"));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Editar Clase")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(controller: nameC, decoration: const InputDecoration(labelText: "Nombre")),
          const SizedBox(height: 10),
          TextField(controller: descC, decoration: const InputDecoration(labelText: "Descripción")),
          const SizedBox(height: 10),
          TextField(controller: centroC, decoration: const InputDecoration(labelText: "Centro")),
          const SizedBox(height: 20),

          InkWell(
            onTap: pickNewImage,
            child: Container(
              height: 180,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: _buildImagePreview(),
              ),
            ),
          ),

          const SizedBox(height: 20),

          isUploading
              ? const Center(child: CircularProgressIndicator())
              : ElevatedButton.icon(
                  onPressed: saveChanges,
                  icon: const Icon(Icons.save),
                  label: const Text("Guardar Cambios"),
                ),
        ],
      ),
    );
  }
}
