import 'package:flutter/material.dart';
import 'package:flutter_bloc_test/presentation/screens/screens.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          ListTile(
            title: Text("Cubits"),
            subtitle: Text("Gestor de estado simple"),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () => context.goNamed(CubitScreen.routeName),
          ),
          ListTile(
            title: Text("Bloc"),
            subtitle: Text("Gestor de estado compuesto"),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () => context.goNamed(BlocScreen.routeName),
          )
        ],
      ),
    );
  }
}