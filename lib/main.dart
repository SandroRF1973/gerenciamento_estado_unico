import 'package:flutter/material.dart';
import 'package:gerenciamento_estado_unico/controllers/state_observable.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gerenciamento de estado',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: false),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final observableCounter = StateObservable(0);

  @override
  initState() {
    observableCounter.addListener(callback);
    super.initState();
  }

  @override
  dispose() {
    observableCounter.removeListener(callback);
    super.dispose();
  }

  void callback() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Gerenciamento de estado')),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text('Valor do estado do StateObserver: ${observableCounter.state}'),
            ElevatedButton(onPressed: () => observableCounter.state++, child: const Text('Incrementar')),
          ],
        ),
      ),
    );
  }
}
