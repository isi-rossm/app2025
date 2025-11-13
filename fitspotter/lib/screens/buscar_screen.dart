import 'package:flutter/material.dart';

class BuscarScreen extends StatefulWidget {
  const BuscarScreen({super.key});

  @override
  State<BuscarScreen> createState() => _BuscarScreenState();
}

class _BuscarScreenState extends State<BuscarScreen> {
  final TextEditingController _searchController = TextEditingController();
  String categoriaSeleccionada = 'Todos';

  final List<String> categorias = [
    'Todos', 'Yoga', 'Fútbol', 'Tenis', 'Boxing', 'Zumba', 'Crossfit'
  ];

  final List<String> filtros = [
    'Horario', 'Ubicación', 'Precio', 'Centro Deportivo'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Buscar', style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              // accion boton filtro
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
            _buildFiltros(),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      controller: _searchController,
      decoration: InputDecoration(
        hintText: 'Buscar clases cerca de ti',
        prefixIcon: const Icon(Icons.search),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
      ),
    );
  }

  Widget _buildCategoriasChips() {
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
            onSelected: (_) {
              setState(() {
                categoriaSeleccionada = categoria;
              });
            },
            selectedColor: Colors.lightBlueAccent, 
            backgroundColor: Colors.grey.shade200,
            labelStyle: TextStyle(
              color: isSelected ? Colors.white : Colors.black87,
            ),
          );
        },
      ),
    );
  }

  Widget _buildFiltros() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: filtros.map((filtro) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0),
            child: FilterChip(
              label: Text(
                filtro,
                overflow: TextOverflow.ellipsis,
              ),
              onSelected: (_) {
                // Acción al seleccionar filtro
              },
            ),
          ),
        );
      }).toList(),
    );
  }
}
