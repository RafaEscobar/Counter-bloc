import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_test/presentation/bloc/counter_bloc/counter_bloc.dart';
import 'package:flutter_bloc_test/presentation/bloc/counter_bloc/counter_event.dart';

class BlocScreen extends StatelessWidget {
  const BlocScreen({super.key});
  static const String routeName = 'bloc-screen';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterBloc(),
      child: _BlocView()
    );
  }
}

class _BlocView extends StatelessWidget {
  const _BlocView();

  //void _increasedCounter(BuildContext context, [int value = 1]) => context.read<CounterBloc>().increasedCounter(value: value); Forma #1
  void _increasedCounter(BuildContext context, [int value = 1]) => context.read<CounterBloc>().add(CounterIncreased(value)); // Forma #2

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: context.select((CounterBloc bloc) => Text("Acciones ${bloc.state.transactionCounter}"),),
        actions: [
          Container(
            margin: EdgeInsets.only(right: 10),
            child: GestureDetector(child: Icon(Icons.refresh), onTap: () => context.read<CounterBloc>().add(CounterReset()))
          )
        ],
      ),
      body: Center(
        child: context.select((CounterBloc bloc) => Text("Valor actual ${bloc.state.counter}"),),
      ),
      floatingActionButton: SizedBox(
        height: 200,
        child: Column(
          spacing: 15,
          children: [
            FloatingActionButton(
              heroTag: 1,
              child: Text("+1"),
              onPressed: () => _increasedCounter(context),
            ),
            FloatingActionButton(
              heroTag: 2,
              child: Text("+2"),
              onPressed: () => _increasedCounter(context, 2),
            ),
            FloatingActionButton(
              heroTag: 3,
              child: Text("+3"),
              onPressed: () => _increasedCounter(context, 3),
            ),
          ],
        ),
      )
    );
  }
}
