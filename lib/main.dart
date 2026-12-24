import 'package:flutter/material.dart';
import 'pages/step_19_1_controller_animation.dart';
import 'pages/step_19_2_animation_control.dart';
import 'pages/step_19_3_curves.dart';
import 'pages/step_19_4_simultaneous.dart';
import 'pages/step_19_5_staggered.dart';

void main() {
  runApp(const AnimationModuleApp());
}

class AnimationModuleApp extends StatelessWidget {
  const AnimationModuleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Модуль 19. Анимация',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: const LessonsMenuPage(),
    );
  }
}

class LessonsMenuPage extends StatelessWidget {
  const LessonsMenuPage({super.key});

  void _open(BuildContext context, Widget page) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('19. Анимация (19.1 – 19.5)')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            title: const Text('19.1 AnimationController и Animation'),
            onTap: () => _open(context, const Step191AnimationPage()),
          ),
          ListTile(
            title: const Text('19.2 Контроль за ходом анимации'),
            onTap: () => _open(context, const Step192ControlPage()),
          ),
          ListTile(
            title: const Text('19.3 Анимация на основе кривых (Curves)'),
            onTap: () => _open(context, const Step193CurvesPage()),
          ),
          ListTile(
            title: const Text('19.4 Одновременная анимация'),
            onTap: () => _open(context, const Step194SimultaneousPage()),
          ),
          ListTile(
            title: const Text('19.5 Поэтапная анимация'),
            onTap: () => _open(context, const Step195StaggeredPage()),
          ),
        ],
      ),
    );
  }
}