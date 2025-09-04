import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static final TextTheme customTextTheme = TextTheme(
    displayLarge: TextStyle(fontSize: 55, fontWeight: FontWeight.bold, letterSpacing: -0.25),
    displayMedium: TextStyle(fontSize: 45, fontWeight: FontWeight.w100),
    displaySmall: TextStyle(fontSize: 35, fontWeight: FontWeight.w200),

    headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.w300 ),
    headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w400),
    headlineSmall: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),

    titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
    titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, letterSpacing: 0.15),
    titleSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, letterSpacing: 0.1),

    bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.normal, letterSpacing: 0.5),
    bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.normal, letterSpacing: 0.25),
    bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.normal, letterSpacing: 0.4),

    labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, letterSpacing: 0.1),
    labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 0.5),
    labelSmall: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, letterSpacing: 0.5),
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Escala Tipográfica',
      theme: ThemeData(
        useMaterial3: true,
        textTheme: customTextTheme,
      ),
      home: const TypographyDemo(),
    );
  }
}

class TypographyDemo extends StatelessWidget {
  const TypographyDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text('Tarea 1 - Texto segun Material Design', style: textTheme.titleLarge)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Text('Display Grande', style: textTheme.displayLarge),
            Text('Display Mediano', style: textTheme.displayMedium),
            Text('Display Chico', style: textTheme.displaySmall),
            Text('Headline Grande', style: textTheme.headlineLarge),
            Text('Headline Mediano', style: textTheme.headlineMedium),
            Text('Headline Chico', style: textTheme.headlineSmall),
            Text('Titulo Grande', style: textTheme.titleLarge),
            Text('Titulo Mediano', style: textTheme.titleMedium),
            Text('Titulo Chico', style: textTheme.titleSmall),
            Text('Cuerpo Grande', style: textTheme.bodyLarge),
            Text('Cuerpo Mediano', style: textTheme.bodyMedium),
            Text('Cuerpo Chico', style: textTheme.bodySmall),
            Text('Label Grande', style: textTheme.labelLarge),
            Text('Label Mediano', style: textTheme.labelMedium),
            Text('Label Chico', style: textTheme.labelSmall),
          ].map((e) => Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: e)).toList(),
        ),
      ),
    );
  }
}
