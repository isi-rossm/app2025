import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

class EditClassScreen extends StatefulWidget {
  final String classId;
  final String initialName;
  final String initialDescription;
  final String initialImageUrl;
  final String initialCentro;

  const EditClassScreen({
    super.key,
    required this.classId,
    required this.initialName,
    required this.initialDescription,
    required this.initialImageUrl,
    required this.initialCentro,
  });

  @override
  State<EditClassScreen> createState() => _EditClassScreenState();
}

class _EditClassScreenState extends State<EditClassScreen> {
  late TextEditingController nameC;
  late TextEditingController descC;
  late TextEditingController centroC;

  File? newImage;

  @override
  void initState() {
    super.initState();
    nameC = TextEditingController(text: widget.initialName);
    descC = TextEditingController(text: widget.initialDescription);
    centroC = TextEditingController(text: widget.initialCentro);
  }

  Future pickNewImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() => newImage = File(picked.path));
    }
  }

  Future<String?> uploadImage(File img) async {
    final path = "clases/${DateTime.now().millisecondsSinceEpoch}.jpg";
    final ref = FirebaseStorage.instance.ref().child(path);
    await ref.putFile(img);
    return await ref.getDownloadURL();
  }

  Future saveChanges() async {
    String imageUrl = widget.initialImageUrl;

    if (newImage != null) {
      final uploaded = await uploadImage(newImage!);
      if (uploaded != null) imageUrl = uploaded;
    }

    await FirebaseFirestore.instance
        .collection("classes")
        .doc(widget.classId)
        .update({
      "name": nameC.text.trim(),
      "description": descC.text.trim(),
      "centro": centroC.text.trim(),
      "imageUrl": imageUrl,
    });

    Navigator.pop(context);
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
              decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
              child: newImage != null
                  ? Image.file(newImage!, fit: BoxFit.cover)
                  : widget.initialImageUrl.isNotEmpty
                      ? Image.network(widget.initialImageUrl, fit: BoxFit.cover)
                      : const Center(child: Text("Sin imagen")),
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton.icon(
            onPressed: saveChanges,
            icon: const Icon(Icons.save),
            label: const Text("Guardar Cambios"),
          ),
        ],
      ),
    );
  }
}
