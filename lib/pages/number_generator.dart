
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
      correct = 0;
      incorrect = 0;
      rounds = 0;
      finished = false;
      generate();
    });
  }

  @override
  void initState() {
    super.initState();
    generate();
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
            Text('Round $rounds / 10', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 30),
            Row(children: [
              for (int i = 0; i < 2; i++)
                Expanded(
                  child: Center(
                    child: InkWell(
                      onTap: finished ? null : () => select(i == 1),
                      child: Container(
                        width: 130,
                        height: 130,
                        margin: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: i == 0 ? Colors.blue : Colors.deepOrange,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          '${i == 0 ? left : right}',
                          style: const TextStyle(
                            fontSize: 38,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ]),
            const SizedBox(height: 30),
            Text('Correct: $correct', style: const TextStyle(color: Colors.green, fontSize: 20)),
            Text('Incorrect: $incorrect', style: const TextStyle(color: Colors.red, fontSize: 20)),
            const SizedBox(height: 20),
            if (finished)
              Text(
                correct == incorrect
                    ? 'GAME OVER!'
                    : correct > incorrect ? 'YOU WON!' : 'YOU LOST!',
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: reset, child: const Text('RESET')),
          ],
        ),
      ),
    );
  }
}
