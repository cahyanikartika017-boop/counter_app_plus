import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _counter = 0;
  final List<String> _history = [];

  void _incrementCounter() {
    setState(() {
      _counter++;
      _addToHistory('Ditambah (+1)');
    });
  }

  void _decrementCounter() {
    setState(() {
      if (_counter > 0) {
        _counter--;
        _addToHistory('Dikurangi (-1)');
      }
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
      _addToHistory('Reset ke 0');
    });
  }

  void _addToHistory(String action) {
    final timestamp = DateTime.now().toString().split('.')[0];
    _history.insert(0, '$timestamp: $action → $_counter');
    if (_history.length > 5) {
      _history.removeLast();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter App Plus'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Jumlah klik:',
              style: TextStyle(fontSize: 20),
            ),
            Text(
              '$_counter',
              style: const TextStyle(
                fontSize: 80,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: _decrementCounter,
                  icon: const Icon(Icons.remove),
                  label: const Text('Kurangi'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15,
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                ElevatedButton.icon(
                  onPressed: _incrementCounter,
                  icon: const Icon(Icons.add),
                  label: const Text('Tambah'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ElevatedButton(
        onPressed: _resetCounter,
        style: ElevatedButton.styleFrom(
         backgroundColor: Colors.red,
          foregroundColor: Colors.white,
           padding: const EdgeInsets.symmetric(
           horizontal: 30,
           vertical: 15,
         ),
         ),
       child: const Text('Reset Counter'), // ← child dipindah ke akhir
        ),
            const SizedBox(height: 40),
            const Text(
              'Riwayat Perubahan:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: _history.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 5,
                    ),
                    child: ListTile(
                      leading: const Icon(Icons.history),
                      title: Text(_history[index]),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _incrementCounter,
        tooltip: 'Tambah',
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
        backgroundColor: Colors.blue,
      ),
    );
  }
}