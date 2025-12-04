import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:fitspotter/theme/theme.dart';

class BuscarScreen extends StatefulWidget {
  const BuscarScreen({super.key});

  @override
  State<BuscarScreen> createState() => _BuscarScreenState();
}

class _BuscarScreenState extends State<BuscarScreen> {
  final TextEditingController _searchController = TextEditingController();
  String categoriaSeleccionada = 'Todos';

  final List<String> categorias = [
    'Todos', 'Yoga', 'Padel', 'Tenis', 'Boxing', 'Zumba', 'Crossfit'
  ];

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<CustomColors>()!;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: customColors.celeste!,
        title: const Text('Buscar', style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            color: Colors.white,
            onPressed: () {
              // iria la accion del boton de filtro
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildSearchBar(),
            const SizedBox(height: 16),
            _buildCategoriasChips(),
            const SizedBox(height: 16),
            Expanded(child: _buildClaseGrid()),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      controller: _searchController,
      decoration: InputDecoration(
        hintText: 'Buscar deportes o centros',
        prefixIcon: const Icon(Icons.search),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
      ),
      onChanged: (_) => setState(() {}),
    );
  }

  Widget _buildCategoriasChips() {
    final customColors = Theme.of(context).extension<CustomColors>()!;

    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categorias.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final categoria = categorias[index];
          final isSelected = categoria == categoriaSeleccionada;

          return ChoiceChip(
            label: Text(categoria),
            selected: isSelected,
            onSelected: (_) => setState(() => categoriaSeleccionada = categoria),
            selectedColor: customColors.celpotente!,
            backgroundColor: Colors.grey.shade200,
            labelStyle: TextStyle(
              color: isSelected ? Colors.white : Colors.black87,
            ),
          );
        },
      ),
    );
  }

  Widget _buildClaseGrid() {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance.collection('classes').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final docs = snapshot.data!.docs;

        final filtered = docs.where((doc) {
          if (categoriaSeleccionada == 'Todos') return true;
          final data = doc.data();
          final name = (data['name'] ?? '').toString().toLowerCase();
          final centro = (data['centro'] ?? '').toString().toLowerCase();
          return name.contains(categoriaSeleccionada.toLowerCase()) ||
              centro.contains(categoriaSeleccionada.toLowerCase());
        }).toList();

        return GridView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: 180,
          ),
          itemCount: filtered.length,
          itemBuilder: (context, index) {
            final data = filtered[index].data();
            final String imagePath = data['imagePath'] ?? '';
            final String name = data['name'] ?? '';
            final String centro = data['centro'] ?? '';
            final customColors = Theme.of(context).extension<CustomColors>()!;

            return FutureBuilder<String>(
              future: imagePath.isNotEmpty
                  ? FirebaseStorage.instance.ref(imagePath).getDownloadURL()
                  : Future.value(''),
              builder: (context, snap) {
                final imageUrl = snap.data ?? '';

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                        child: Container(
                          height: 110,
                          width: double.infinity,
                          color: Colors.white,
                          child: imageUrl.isNotEmpty
                              ? Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Image.network(imageUrl, fit: BoxFit.contain),
                                  ),
                                )
                              : const Center(child: Text("Sin imagen")),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              centro,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: customColors.verdosos,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              name,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
