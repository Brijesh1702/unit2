// 10. Build a complete widget lifecycle logger utility: a wrapper StatefulWidget that logs every lifecycle event (with timestamps) for any child widget passed to it, and demonstrate it wrapping a Counter widget.
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: LifecycleLoggerDemo()));

class LifecycleLogger extends StatefulWidget {
  final Widget child;
  const LifecycleLogger({super.key, required this.child});

  @override
  State<LifecycleLogger> createState() => _LifecycleLoggerState();
}

class _LifecycleLoggerState extends State<LifecycleLogger> {
  @override
  void initState() {
    super.initState();
    _log('initState');
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _log('didChangeDependencies');
  }

  @override
  void didUpdateWidget(covariant LifecycleLogger oldWidget) {
    super.didUpdateWidget(oldWidget);
    _log('didUpdateWidget');
  }

  @override
  void deactivate() {
    _log('deactivate');
    super.deactivate();
  }

  @override
  void dispose() {
    _log('dispose');
    super.dispose();
  }

  void _log(String event) {
    debugPrint('[${DateTime.now()}] Lifecycle Event: $event');
  }

  @override
  Widget build(BuildContext context) {
    _log('build');
    return widget.child;
  }
}

class LifecycleLoggerDemo extends StatefulWidget {
  const LifecycleLoggerDemo({super.key});

  @override
  State<LifecycleLoggerDemo> createState() => _LifecycleLoggerDemoState();
}

class _LifecycleLoggerDemoState extends State<LifecycleLoggerDemo> {
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lifecycle Logger')),
      body: Center(
        child: LifecycleLogger(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Wrapped Counter Widget'),
              Text('$_counter', style: const TextStyle(fontSize: 30)),
              ElevatedButton(
                onPressed: () => setState(() => _counter++),
                child: const Text('Increment to trigger build'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
