import 'package:flutter/material.dart';

class Step193CurvesPage extends StatefulWidget {
  const Step193CurvesPage({super.key});

  @override
  State<Step193CurvesPage> createState() => _Step193CurvesPageState();
}

class _Step193CurvesPageState extends State<Step193CurvesPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _curvedAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    final curve = CurvedAnimation(
      parent: _controller,
      curve: Curves.bounceOut,
      reverseCurve: Curves.easeIn,
    );

    _curvedAnimation = Tween<double>(begin: 0, end: 180).animate(curve);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    if (_controller.status == AnimationStatus.completed) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('19.3 Кривые (Curves)')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedBuilder(
              animation: _curvedAnimation,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(_curvedAnimation.value, 0),
                  child: Container(
                    width: 90,
                    height: 90,
                    color: Colors.orange,
                  ),
                );
              },
            ),
            const SizedBox(height: 36),
            ElevatedButton(
              onPressed: _toggle,
              child: const Text('Запустить / Вернуть (Curves.bounceOut)'),
            ),
          ],
        ),
      ),
    );
  }
}