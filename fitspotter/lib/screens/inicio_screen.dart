import 'package:flutter/material.dart';
import 'package:fitspotter/screens/pilates_detail_screen.dart';
import 'package:fitspotter/theme/theme.dart';

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<CustomColors>()!;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: customColors.celeste,
        title: const Text('Bienvenida, Isidora', style: TextStyle(color: Colors.white)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),

            Text(
              'Explora deportes',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: customColors.verdosos,
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  SportCard(title: 'Yoga', imagePath: 'assets/images/yoga.jpeg'),
                  SportCard(title: 'Padel', imagePath: 'assets/images/padel.jpg'),
                  SportCard(title: 'Tenis', imagePath: 'assets/images/tenis.jpeg'),
                  SportCard(title: 'Fútbol', imagePath: 'assets/images/futbol.jpeg'),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  SportCard(title: 'Boxing', imagePath: 'assets/images/boxing.jpg'),
                  SportCard(title: 'Pilates', imagePath: 'assets/images/pilates1.jpeg'),
                  SportCard(title: 'Zumba', imagePath: 'assets/images/zumba.jpg'),
                  SportCard(title: 'Crossfit', imagePath: 'assets/images/crossfit.jpg'),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Text(
              'Clases que te podrían gustar',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: customColors.verdosos,
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const PilatesDetailScreen(),
                        ),
                      );
                    },
                    child: ClassCard(
                      place: 'C.deportivo la reina',
                      title: 'Pilates',
                      image: 'assets/images/clases_pilates.jpg',
                      dayTime: 'MIE-JUE 20:00 HRS',
                      textColor: customColors.verdosos!,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ClassCard(
                    place: 'Canchas club de tenis',
                    title: 'Clases de tenis',
                    image: 'assets/images/clase_tenis.jpeg',
                    dayTime: 'JUE-VIE 14:00 HRS',
                    textColor: customColors.verdosos!,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            Text(
              'Clubes deportivos',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: customColors.verdosos,
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              height: 150,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  CenterCard(title: 'Canchas Francisco', imagePath: 'assets/images/cancha_francisco.jpg'),
                  CenterCard(title: 'Club Haus', imagePath: 'assets/images/club_haus.jpg'),
                  CenterCard(title: 'Club Atletico', imagePath: 'assets/images/club_atletico.jpg'),
                ],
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
            colors: [Colors.black.withAlpha(153), Colors.transparent],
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
  final Color textColor;

  const ClassCard({
    super.key,
    required this.image,
    required this.place,
    required this.title,
    required this.dayTime,
    required this.textColor,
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
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              image,
              height: 100,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(place, style: const TextStyle(fontSize: 10, color: Colors.black87)),
                Text(title,
                    style: TextStyle(
                        fontSize: 14, color: textColor, fontWeight: FontWeight.bold)),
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

class CenterCard extends StatelessWidget {
  final String title;
  final String imagePath;

  const CenterCard({super.key, required this.title, required this.imagePath});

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
            colors: [Colors.black.withAlpha(153), Colors.transparent],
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
