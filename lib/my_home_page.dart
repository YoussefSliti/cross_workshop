import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/counter_provider.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // rebuilds when counter changes
    final counter = context.watch<CounterProvider>().count;

    return Scaffold(
      appBar: AppBar(title: const Text('Provider Example')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Count: $counter', style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // do not rebuild the button — use read()
                context.read<CounterProvider>().increment();
              },
              child: const Text('Increment'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              // reset() is not defined on CounterProvider; disable the button to avoid the compile error
              onPressed: null,
              child: const Text('Reset (unavailable)'),
            ),
          ],
        ),
      ),
    );
  }
}
