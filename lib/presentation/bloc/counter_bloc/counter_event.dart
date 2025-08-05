
abstract class CounterEvent {
  const CounterEvent();
}

class CounterIncreased extends CounterEvent {
  const CounterIncreased(this.value);
  final int value;
}

class CounterReset extends CounterEvent {}