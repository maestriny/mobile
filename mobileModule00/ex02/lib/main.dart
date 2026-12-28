import 'package:flutter/material.dart';

void main() => runApp(const MainApp());

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) =>
      const MaterialApp(home: CalculatorPage());
}

class CalculatorPage extends StatelessWidget {
  const CalculatorPage({super.key});

  void _onPressed(String label) => debugPrint('button pressed :$label');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculator'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Column(
        children: [
          const Expanded(
            child: Display(expression: '0', result: '0'),
          ),
          Expanded(child: Keypad(onPressed: _onPressed)),
        ],
      ),
    );
  }
}

class Display extends StatelessWidget {
  const Display({super.key, required this.expression, required this.result});

  final String expression;
  final String result;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final text in [expression, result])
            Text(
              text,
              textAlign: TextAlign.end,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
        ],
      ),
    );
  }
}

class Keypad extends StatelessWidget {
  const Keypad({super.key, required this.onPressed});

  static const _rows = [
    ['7', '8', '9', 'C', 'AC'],
    ['4', '5', '6', '+', '-'],
    ['1', '2', '3', '*', '/'],
    ['0', '.', '='],
  ];

  final ValueChanged<String> onPressed;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Theme.of(context).colorScheme.primaryContainer,
      child: SafeArea(
        child: Column(
          children: [
            for (final row in _rows)
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final label in row)
                      Expanded(
                        // fills the rest of the last row
                        flex: label == '=' ? 3 : 1,
                        child: TextButton(
                          onPressed: () => onPressed(label),
                          child: Text(label),
                        ),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
