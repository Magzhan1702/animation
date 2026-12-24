import 'package:flutter/material.dart';

class Step192ControlPage extends StatefulWidget {
  const Step192ControlPage({super.key});

  @override
  State<Step192ControlPage> createState() => _Step192ControlPageState();
}

class _Step192ControlPageState extends State<Step192ControlPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  String _statusText = 'dismissed';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _scaleAnimation = Tween<double>(begin: 0.6, end: 1.3).animate(_controller)
      ..addStatusListener((status) {
        setState(() {
          _statusText = status.name;
        });
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('19.2 Контроль за ходом анимации')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Статус: $_statusText'),
          const SizedBox(height: 24),
          SizedBox(
            height: 180,
            child: Center(
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Container(
                  width: 100,
                  height: 100,
                  color: Colors.orange,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () => _controller.forward(),
                child: const Text('Forward'),
              ),
              ElevatedButton(
                onPressed: () => _controller.reverse(),
                child: const Text('Reverse'),
              ),
              ElevatedButton(
                onPressed: () => _controller.stop(),
                child: const Text('Stop'),
              ),
              ElevatedButton(
                onPressed: () => _controller.repeat(reverse: true),
                child: const Text('Repeat'),
              ),
              ElevatedButton(
                onPressed: () => _controller.reset(),
                child: const Text('Reset'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
