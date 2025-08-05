import 'package:flutter/material.dart';

class BlocScreen extends StatelessWidget {
  const BlocScreen({super.key});
  static const String routeName = 'bloc-screen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Bloc"),
        actions: [
          GestureDetector(
            child: Icon(Icons.refresh),
            onTap: () => (),
          )
        ],
      ),
      body: Center(
        child: Text("Valor actual: "),
      ),
      floatingActionButton: Column(
        spacing: 15,
        children: [
          FloatingActionButton(
            heroTag: 1,
            child: Text("+1"),
            onPressed: () => (),
          ),
          FloatingActionButton(
            heroTag: 2,
            child: Text("+2"),
            onPressed: () => (),
          ),
          FloatingActionButton(
            heroTag: 3,
            child: Text("+3"),
            onPressed: () => (),
          )
        ],
      ),
    );
  }
}