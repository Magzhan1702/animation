import 'package:flutter/material.dart';

class Step195StaggeredPage extends StatefulWidget {
  const Step195StaggeredPage({super.key});

  @override
  State<Step195StaggeredPage> createState() => _Step195StaggeredPageState();
}

class _Step195StaggeredPageState extends State<Step195StaggeredPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacityAnim;
  late final Animation<double> _widthAnim;
  late final Animation<double> _heightAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    // Этап 1 (0.0 -> 0.35): появление
    _opacityAnim = Tween<double>(begin: 0.2, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.35, curve: Curves.easeIn),
      ),
    );

    // Этап 2 (0.35 -> 0.70): расширение
    _widthAnim = Tween<double>(begin: 80, end: 220).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.35, 0.70, curve: Curves.easeOut),
      ),
    );

    // Этап 3 (0.70 -> 1.0): увеличение высоты
    _heightAnim = Tween<double>(begin: 80, end: 160).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.70, 1.0, curve: Curves.bounceOut),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('19.5 Поэтапная анимация')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 200,
            child: Center(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Opacity(
                    opacity: _opacityAnim.value,
                    child: Container(
                      width: _widthAnim.value,
                      height: _heightAnim.value,
                      color: Colors.orange,
                    ),
                  );
                },
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () => _controller.forward(from: 0.0),
            child: const Text('Запустить поэтапную анимацию'),
          ),
        ],
      ),
    );
  }
}