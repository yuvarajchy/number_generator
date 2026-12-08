
import 'package:flutter/material.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() =>
      _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {
  int left = 40, right = 90;
  int correct = 0, incorrect = 0, rounds = 0;
  bool finished = false;

  void generate() {
    left = (left + 17) % 100 + 1;
    right = (right + 23) % 100 + 1;

    if (left == right) right = right % 100 + 1;
  }

  void select(bool isRight) {
    if (finished) return;

    setState(() {
      if ((isRight ? right : left) > (isRight ? left : right)) {
        correct++;
      } else {
        incorrect++;
      }

      rounds++;

      if (correct == 5 || incorrect == 5 || rounds == 10) {
        finished = true;
      } else {
        generate();
      }
    });
  }

  void reset() {
    setState(() {
      left = 40;
      right = 90;
      correct = 0;
      incorrect = 0;
      rounds = 0;
      finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Number Generator')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Round $rounds / 10'),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: finished ? null : () => select(false),
                  child: Text('$left'),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: finished ? null : () => select(true),
                  child: Text('$right'),
                ),
              ],
            ),
            Text('Correct: $correct'),
            Text('Incorrect: $incorrect'),
            if (finished)
              Text(
                correct >= 5 ? 'YOU WON!' : 'YOU LOST!',
                style: const TextStyle(fontSize: 25),
              ),
            ElevatedButton(
              onPressed: reset,
              child: const Text('RESET'),
            ),
          ],
        ),
      ),
    );
  }
}
