// Bagian 1: Import package Flutter
import 'package:flutter/material.dart';

// Bagian 2: Fungsi utama (entry point aplikasi)
void main() => runApp(const MyApp());

// Bagian 3: Widget utama aplikasi
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const CounterPage(), // Memanggil halaman utama
      debugShowCheckedModeBanner: false,
    );
  }
}

// Bagian 4: Stateful widget (memiliki state yang bisa berubah)
class CounterPage extends StatefulWidget {
  const CounterPage({Key? key}) : super(key: key);

  @override
  State<CounterPage> createState() => _CounterPageState();
}

// Bagian 5: State dari widget CounterPage
class _CounterPageState extends State<CounterPage> {
  int _counter = 0; // Variabel untuk menyimpan nilai counter

  // Fungsi untuk menambah nilai counter
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  // Fungsi untuk mengurangi nilai counter
  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  // Fungsi untuk mereset nilai counter
  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  // Bagian 6: Membangun tampilan UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Praktikum setState()')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Nilai Counter Saat Ini:',
              style: TextStyle(fontSize: 20),
            ),
            Text(
              '$_counter',
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // Tombol Reset
            ElevatedButton(
              onPressed: _resetCounter,
              child: const Text('Reset Counter'),
            ),

            const SizedBox(height: 20),

            // Tombol Increment & Decrement
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _incrementCounter,
                  child: const Text('+'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _decrementCounter,
                  child: const Text('-'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
