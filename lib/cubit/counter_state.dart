abstract class CounterState {}

class CounterInitialState extends CounterState {

}

class CounterLoadingState extends CounterState {}

class CounterSuccessState extends CounterState {
  final int counter;
  CounterSuccessState(this.counter);
}


class CounterErrorState extends CounterState {
  final String errorMessage;
  CounterErrorState(this.errorMessage);
}
