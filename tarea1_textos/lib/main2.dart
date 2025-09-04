import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Tarea 1 - Textos y Material Design'),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16.0),
          children: const [
            H1('Título (H1)'),
            SizedBox(height: 24),

            H2('Subtítulo (H2)'),
            SizedBox(height: 24),

            H3('(H3)'),
            SizedBox(height: 24),

            H4('(H4)'),
            SizedBox(height: 24),

            H5('(H5)'),
            SizedBox(height: 24),

            H6('(H6)'),
            SizedBox(height: 24),

            BodyText('Texto normal body'),
            SizedBox(height: 16),

            CaptionText('Texto captions'),
            SizedBox(height: 16),

            OverlineText('Texto en mayúsculas pequeñas'),
          ],
        ),
      ),
    );
  }
}

// Estilos simulando la escala Material Design (MD2)
class H1 extends StatelessWidget {
  final String text;
  const H1(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 80,
        fontWeight: FontWeight.w300,
        letterSpacing: -1.5,
      ),
    );
  }
}

class H2 extends StatelessWidget {
  final String text;
  const H2(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 60,
        fontWeight: FontWeight.w300,
        letterSpacing: -0.5,
      ),
    );
  }
}

class H3 extends StatelessWidget {
  final String text;
  const H3(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 48,
        fontWeight: FontWeight.normal,
      ),
    );
  }
}

class H4 extends StatelessWidget {
  final String text;
  const H4(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 34,
        fontWeight: FontWeight.normal,
        letterSpacing: 0.25,
      ),
    );
  }
}

class H5 extends StatelessWidget {
  final String text;
  const H5(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.normal,
      ),
    );
  }
}

class H6 extends StatelessWidget {
  final String text;
  const H6(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.15,
      ),
    );
  }
}

class BodyText extends StatelessWidget {
  final String text;
  const BodyText(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        letterSpacing: 0.5,
      ),
    );
  } 
}

class CaptionText extends StatelessWidget {
  final String text;
  const CaptionText(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.normal,
        letterSpacing: 0.4,
      ),
    );
  }
}

class OverlineText extends StatelessWidget {
  final String text;
  const OverlineText(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: const TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.normal,
        letterSpacing: 1.5,
      ), 
    );
  }
}
