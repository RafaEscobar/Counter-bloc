import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_test/presentation/bloc/counter_cubit/counter_cubit.dart';

class CubitScreen extends StatelessWidget {
  const CubitScreen({super.key});
  static const String routeName = 'cubit-screen';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterCubit(),
      child: _CubitView(),
    );
  }
}

class _CubitView extends StatelessWidget {
  const _CubitView();

  @override
  Widget build(BuildContext context) {
    final currentCubit = context.read<CounterCubit>();

    return Scaffold(
      appBar: AppBar(
        title: context.select((CounterCubit cubit) => Text("Acciones: ${cubit.state.transactionCounter}"),),
        actions: [
          Container(
            margin: EdgeInsets.only(right: 10),
            child: GestureDetector(child: Icon(Icons.refresh), onTap: () => currentCubit.reset()),
          )
        ],
      ),
      body: Center(
        child: BlocBuilder<CounterCubit, CounterState>(
          //buildWhen: (previous, current) => current.counter != previous.counter,
          builder: (context, state) {
            print("[X] cambio el counter en el estado");
            return Text("Valor actual: ${state.counter}");
          },
        ),
      ),
      floatingActionButton: SizedBox(
        height: 200,
        child: Column(
          spacing: 15,
          children: [
            FloatingActionButton(
              heroTag: 1,
              child: Text("+1"),
              onPressed: () => currentCubit.increaseBy(1),
            ),
            FloatingActionButton(
              heroTag: 2,
              child: Text("+2"),
              onPressed: () => currentCubit.increaseBy(2),
            ),
            FloatingActionButton(
              heroTag: 3,
              child: Text("+3"),
              onPressed: () => currentCubit.increaseBy(3),
            ),
          ],
        ),
      ),
    );
  }
}
