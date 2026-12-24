import 'package:flutter/material.dart';

class Step191AnimationPage extends StatefulWidget {
  const Step191AnimationPage({super.key});

  @override
  State<Step191AnimationPage> createState() => _Step191AnimationPageState();
}

class _Step191AnimationPageState extends State<Step191AnimationPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _sizeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _sizeAnimation = Tween<double>(begin: 100.0, end: 200.0).animate(_controller);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('19.1 AnimationController & Animation')),
      body: Center(
        child: AnimatedBuilder(
          animation: _sizeAnimation,
          builder: (context, child) {
            return Container(
              width: _sizeAnimation.value,
              height: _sizeAnimation.value,
              decoration: const BoxDecoration(
                color: Colors.orange,
              ),
            );
          },
        ),
      ),
    );
  }
}