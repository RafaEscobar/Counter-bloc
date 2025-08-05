
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_test/presentation/bloc/counter_bloc/counter_event.dart';
import 'package:flutter_bloc_test/presentation/bloc/counter_bloc/counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState>{
  CounterBloc() : super(const CounterState()) {
    on<CounterIncreased>(_onCounterIncresed);
    on<CounterReset>(_onReset);
  }

  void _onCounterIncresed(CounterIncreased event, Emitter<CounterState> emit) {
    emit(state.copyWith(
      counter: state.counter + event.value,
      transactionCounter: state.transactionCounter + 1
    ));
  }

  void _onReset(CounterReset event, Emitter<CounterState> emit) {
    emit(state.copyWith(
      counter: 0
    ));
  }

  void increasedCounter({int value = 1}) {
    add(CounterIncreased(value));
  }
}