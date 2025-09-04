import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Integración Completa',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Integración de Temas'),
          leading: const Icon(Icons.menu),
          actions: const [Icon(Icons.more_vert)],
        ),
        body: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            const Text(
              'Título Principal (H1)',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w300,
                letterSpacing: -1.5,
              ),
            ),
            const SizedBox(height: 24),

            // Card con encabezado y descripción
            _buildCard(
              title: 'Card 1',
              description: 'Descripción de la tarjeta. Aquí puedes agregar más detalles sobre el contenido.',
              avatarColor: Colors.blue,
            ),
            const Divider(),

            // Card con dos columnas dentro de Row
            Row(
              children: [
                Expanded(
                  child: _buildCard(
                    title: 'Card 2',
                    description: 'Otra descripción diferente para esta tarjeta.',
                    avatarColor: Colors.green,
                  ),
                ),
                Expanded(
                  child: _buildCard(
                    title: 'Card 3',
                    description: 'Una tercera descripción para completar el ejemplo.',
                    avatarColor: Colors.orange,
                  ),
                ),
              ],
            ),
            const Divider(),

            // Lista simple con Divider
            const ListTile(
              leading: CircleAvatar(backgroundColor: Colors.blue),
              title: Text('Item 1'),
              trailing: ElevatedButton(
                onPressed: null,
                child: Text('Acción'),
              ),
            ),
            const Divider(),
            const ListTile(
              leading: CircleAvatar(backgroundColor: Colors.green),
              title: Text('Item 2'),
              trailing: ElevatedButton(
                onPressed: null,
                child: Text('Acción'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard({
    required String title,
    required String description,
    required Color avatarColor,
  }) {
    return Card(
      elevation: 4.0,
      margin: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: avatarColor,
                ),
                const SizedBox(width: 12),
                const Text(
                  'Encabezado',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700, // Negrita
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 200,
            color: const Color.fromARGB(255, 197, 197, 197),
            width: double.infinity,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 16.0),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 8.0),
            child: Text(
              description,
              style: const TextStyle(fontSize: 14),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {},
              child: const Text('Ver más'),
            ),
          ),
        ],
      ),
    );
  }
}
