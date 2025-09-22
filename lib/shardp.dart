import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class shard extends StatefulWidget {
  const shard({super.key});

  @override
  State<shard> createState() => _shardState();
}

class _shardState extends State<shard> {

  void initState() {
    super.initState();
    _loadCounter();
  }

  Future<void> _loadCounter() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _counter = prefs.getInt('counter') ?? 0;
    });
  }

  Future<void> _saveCounter() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt('counter', _counter);
  }

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
    _saveCounter();
  }


  int _counter = 0;



  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
         backgroundColor: Colors.blueGrey,
         title: Text("MAGIC"),

       ),
      body: Center(
        child: Column(
               mainAxisAlignment: MainAxisAlignment.center,
           children:  <Widget>[
             const Text('click the button:'),
             Text(
               '$_counter',
               style: Theme.of(context).textTheme.headlineMedium,
             ),
           ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
