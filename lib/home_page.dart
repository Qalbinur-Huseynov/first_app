import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: HomePage()));
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int number = 0;

  void add() {
    if (number < 20) {
      setState(() {
        number++;
      });
    }
  }

  void subtract() {
    if (number > 0) {
      setState(() {
        number--;
      });
    }
  }

  void reset() {
    setState(() {
      number = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 11, 107, 204),
        title: const Text('First App'),
      ),
      body: Center(
        child: ColoredBox(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
            child: Text(
              number.toString(),
              style: TextStyle(
                color: number == 20 ? Colors.red : Colors.black,
                fontSize: 44,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),

      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // resert
          FloatingActionButton(
            onPressed: reset,

            backgroundColor: Colors.white,
            heroTag: 'reset',
            child: const Icon(Icons.refresh),
          ),
          const SizedBox(width: 15),

          // subtract
          FloatingActionButton(
            onPressed: subtract,
            backgroundColor: Colors.white,
            heroTag: 'subtract',
            child: const Icon(Icons.remove),
          ),
          const SizedBox(width: 15),

          // add
          FloatingActionButton(
            onPressed: add,
            backgroundColor: Colors.white,
            heroTag: 'add',
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
