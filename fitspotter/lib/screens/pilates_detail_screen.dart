import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fitspotter/theme/theme.dart';

class PilatesDetailScreen extends StatefulWidget {
  const PilatesDetailScreen({super.key});

  @override
  State<PilatesDetailScreen> createState() => _PilatesDetailScreenState();
}

class _PilatesDetailScreenState extends State<PilatesDetailScreen> {
  final String className = 'Pilates';
  final String location = 'Centro municipal la reina';
  final String level = 'Nivel medio';
  String selectedHorario = '7:00 - 8:00 AM';

  bool isFavorited = false;

  final CollectionReference favoritosCollection =
      FirebaseFirestore.instance.collection('favoritos');

  @override
  void initState() {
    super.initState();
    _checkIfFavorited();
  }

  Future<void> _checkIfFavorited() async {
    final query = await favoritosCollection
        .where('nombre', isEqualTo: className)
        .where('lugar', isEqualTo: location)
        .where('horario', isEqualTo: selectedHorario)
        .get();

    setState(() {
      isFavorited = query.docs.isNotEmpty;
    });
  }

  void _showHorariosBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        final horarios = [
          '6:00 - 7:00 AM',
          '7:00 - 8:00 AM',
          '8:00 - 9:00 AM',
          '5:00 - 6:00 PM',
          '6:00 - 7:00 PM',
        ];

        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Selecciona un horario',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ...horarios.map((horario) => ListTile(
                    title: Text(horario),
                    onTap: () {
                      setState(() {
                        selectedHorario = horario;
                      });
                      Navigator.pop(context);
                      _checkIfFavorited();
                    },
                  )),
            ],
          ),
        );
      },
    );
  }

  Future<void> _addToFavorites() async {
    await favoritosCollection.add({
      'nombre': className,
      'lugar': location,
      'nivel': level,
      'horario': selectedHorario,
      'fechaCreacion': FieldValue.serverTimestamp(),
    });
  }

  Future<void> _removeFromFavorites() async {
    final query = await favoritosCollection
        .where('nombre', isEqualTo: className)
        .where('lugar', isEqualTo: location)
        .where('horario', isEqualTo: selectedHorario)
        .get();
    for (var doc in query.docs) {
      await doc.reference.delete();
    }
  }

  void _onFavoritePressed() async {
    setState(() {
      isFavorited = !isFavorited;
    });
    if (isFavorited) {
      await _addToFavorites();
    } else {
      await _removeFromFavorites();
    }
  }

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<CustomColors>()!;

    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
        children: [
          const SizedBox(height: 40),
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  'assets/images/clases_pilates.jpg',
                  fit: BoxFit.cover,
                  height: 250,
                  width: double.infinity,
                ),
              ),
              Positioned(
                top: 16,
                left: 8,
                child: CircleAvatar(
                  backgroundColor: Colors.white70,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.black),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                className,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: customColors.verdosos,
                ),
              ),
              IconButton(
                icon: Icon(
                  isFavorited ? Icons.favorite : Icons.favorite_border,
                  color: isFavorited ? Colors.red : Colors.grey,
                  size: 30,
                ),
                onPressed: _onFavoritePressed,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            location,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          Text(
            level,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              TextButton(
                onPressed: () {},
                child: const Text(
                  '6 Vacantes disponibles',
                  style: TextStyle(
                    color: Colors.blue,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.notifications_none, color: Colors.green),
              const SizedBox(width: 8),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'Notificarme cuando este disponible',
                  style: TextStyle(
                    color: Colors.green,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Text(
                '🕒 $selectedHorario',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: _showHorariosBottomSheet,
                child: const Text(
                  'Más opciones de horario',
                  style: TextStyle(
                    color: Colors.blue,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: customColors.celeste, // color celeste del theme
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                elevation: 4,
              ),
              onPressed: () {
                // Acción para reservar clase
              },
              child: const Text(
                'Reservar clase',
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
