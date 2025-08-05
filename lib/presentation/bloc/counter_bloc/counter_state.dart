
import 'package:equatable/equatable.dart';

class CounterState extends Equatable{
  const CounterState({
    this.counter = 2,
    this.transactionCounter = 0
  });

  final int counter;
  final int transactionCounter;

  CounterState copyWith({
    int? counter,
    int? transactionCounter
  }) => CounterState(
    counter: counter ?? this.counter,
    transactionCounter: transactionCounter ?? this.transactionCounter
  );

  @override
  List<Object?> get props => [counter, transactionCounter];
}