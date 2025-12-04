import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'add_class_screen.dart';
import 'edit_class_screen.dart';

class FitnessClassesScreen extends StatelessWidget {
  const FitnessClassesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Clases Disponibles"),
        backgroundColor: Colors.blue,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddClassScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("classes")
            .orderBy("name")
            .snapshots(),

        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final classes = snapshot.data!.docs;

          if (classes.isEmpty) {
            return const Center(child: Text("No hay clases registradas"));
          }

          return ListView.builder(
            itemCount: classes.length,
            itemBuilder: (context, index) {
              final doc = classes[index];
              final data = doc.data() as Map<String, dynamic>;

              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EditClassScreen(
                          classId: doc.id,
                          initialName: data["name"] ?? "",
                          initialDescription: data["description"] ?? "",
                          initialImageUrl: data["imageUrl"] ?? "",
                          initialCentro: data["centro"] ?? "",
                        ),
                      ),
                    );
                  },

                  leading: data["imageUrl"] != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: Image.network(
                            data["imageUrl"],
                            width: 55,
                            height: 55,
                            fit: BoxFit.cover,
                          ),
                        )
                      : const Icon(Icons.image_not_supported, size: 40),

                  title: Text(data["name"] ?? "Sin nombre"),

                  subtitle: Text(
                    "${data["description"] ?? ''}\nCentro: ${data["centro"] ?? ''}\nHorario: ${data["schedule"] ?? 'N/A'}",
                  ),

                  isThreeLine: true,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
