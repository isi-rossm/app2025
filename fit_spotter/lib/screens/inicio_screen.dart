import 'package:flutter/material.dart';

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Bienvenida, Mariana'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.search, color: Colors.white),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),

            // Explora deportes
            const Text(
              'Explora deportes',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  SportCard(title: 'Yoga', imagePath: 'assets/images/yoga.jpeg'),
                  SportCard(title: 'Fútbol', imagePath: 'assets/images/futbol.jpeg'),
                  SportCard(title: 'Tenis', imagePath: 'assets/images/tenis.jpeg'),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Clases sugeridas
            const Text(
              'Clases que te podrían gustar',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal),
            ),
            const SizedBox(height: 18),
            Row(
              children: const [
                Expanded(
                  child: ClassCard(
                    place: 'C.deportivo la reina',
                    title: 'Pilates',
                    image: 'assets/images/pilates.jpeg',
                    dayTime: 'MIE-JUE 20:00 HRS',
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ClassCard(
                    place: 'Canchas francisco',
                    title: 'Clases de tenis',
                    image: 'assets/images/clase_tenis.jpeg',
                    dayTime: 'JUE-VIE 14:00 HRS',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Comunidad Fit
            const Text(
              'Comunidad Fit',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 80,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: List.generate(
                  6,
                  (index) => Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: CircleAvatar(
                      radius: 35,
                      backgroundImage: AssetImage(
                        'assets/images/yoga.jpeg', // Puedes cambiar a otras si quieres
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class SportCard extends StatelessWidget {
  final String title;
  final String imagePath;

  const SportCard({super.key, required this.title, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
      ),
      child: Container(
        alignment: Alignment.bottomCenter,
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: LinearGradient(
            // ignore: deprecated_member_use
            colors: [Colors.black.withOpacity(0.6), Colors.transparent],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
        ),
        child: Text(
          title,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class ClassCard extends StatelessWidget {
  final String image;
  final String place;
  final String title;
  final String dayTime;

  const ClassCard({
    super.key,
    required this.image,
    required this.place,
    required this.title,
    required this.dayTime,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              image,
              height: 100,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(place,
                    style: const TextStyle(
                        fontSize: 10, color: Colors.black87)),
                Text(title,
                    style: const TextStyle(
                        fontSize: 14,
                        color: Colors.teal,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 14),
                    const SizedBox(width: 4),
                    Text(dayTime,
                        style: const TextStyle(fontSize: 11, color: Colors.black87)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
