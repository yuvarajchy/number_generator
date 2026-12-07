
import 'dart:math';
import 'package:flutter/material.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() => _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {
  final random = Random();

  int left = 40, right = 90, correct = 0, incorrect = 0, rounds = 0;
  bool finished = false;

  void generate() {
    left = random.nextInt(100) + 1;
    do {
      right = random.nextInt(100) + 1;
    } while (left == right);
  }

  void select(bool chooseRight) {
    if (finished) return;

    setState(() {
      if ((chooseRight ? right : left) >
          (chooseRight ? left : right)) {
        correct++;
      } else {
        incorrect++;
      }

      rounds++;
      if (rounds == 10) {
        finished = true;
      } else {
        generate();
      }
    });
  }

  void reset() {
    setState(() {
      correct = 0;
      incorrect = 0;
      rounds = 0;
      finished = false;
      generate();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Number Generator')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Round ${rounds + (finished ? 0 : 1)} / 10'),
            const SizedBox(height: 25),
            Row(children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: finished ? null : () => select(false),
                  child: Text('LEFT\n$left'),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: ElevatedButton(
                  onPressed: finished ? null : () => select(true),
                  child: Text('RIGHT\n$right'),
                ),
              ),
            ]),
            const SizedBox(height: 25),
            Text('Correct: $correct'),
            Text('Incorrect: $incorrect'),
            const SizedBox(height: 20),
            if (finished)
              Text(
                correct >= 5 ? 'YOU WON!' : 'YOU LOST!',
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: reset,
              child: const Text('RESET GAME'),
            ),
          ],
        ),
      ),
    );
  }
}
