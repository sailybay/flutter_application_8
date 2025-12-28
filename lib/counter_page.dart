import 'package:flutter/material.dart';
import 'package:flutter_application_8/counter_model.dart';

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  final CounterModel counterModel = CounterModel();
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadCounter();
  }

  Future<void> loadCounter() async {
    await counterModel.loadCounter();
    setState(() {
      isLoading = false;
    });
  }

  Future<void> incrementCounter() async {
    await counterModel.increment();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter Example')),
      body: Center(
        child: isLoading
            ? const CircularProgressIndicator()
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Counter: ${counterModel.counter}',
                    style: const TextStyle(fontSize: 32),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: incrementCounter,
                    child: const Text('Increment'),
                  ),
                ],
              ),
      ),
    );
  }
}
