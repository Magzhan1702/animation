import 'package:flutter/material.dart';

class Step194SimultaneousPage extends StatefulWidget {
  const Step194SimultaneousPage({super.key});

  @override
  State<Step194SimultaneousPage> createState() => _Step194SimultaneousPageState();
}

class _Step194SimultaneousPageState extends State<Step194SimultaneousPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _sizeAnim;
  late final Animation<double> _angleAnim;
  late final Animation<Color?> _colorAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _sizeAnim = Tween<double>(begin: 80, end: 160).animate(_controller);
    _angleAnim = Tween<double>(begin: 0, end: 1.57).animate(_controller);
    _colorAnim = ColorTween(
      begin: Colors.orange,
      end: Colors.deepPurple,
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('19.4 Одновременная анимация')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 200,
            child: Center(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Transform.rotate(
                    angle: _angleAnim.value,
                    child: Container(
                      width: _sizeAnim.value,
                      height: _sizeAnim.value,
                      color: _colorAnim.value,
                    ),
                  );
                },
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              if (_controller.isCompleted) {
                _controller.reverse();
              } else {
                _controller.forward();
              }
            },
            child: const Text('Анимировать размер, поворот и цвет'),
          ),
        ],
      ),
    );
  }
}