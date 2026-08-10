import 'package:flutter_bloc/flutter_bloc.dart';
import 'counter_state.dart';

class CounterCubit extends Cubit<CounterState> {
  // تمرير الحالة الابتدائية للـ super
  CounterCubit() : super(CounterInitialState());

  int counter = 0;

  void increment() {
    // مثال: فحص شرط قبل الزيادة
    if (counter >= 7) {
      emit(CounterErrorState("You reached max level"));
    } else {
      counter++;
      emit(CounterSuccessState(counter));
    }
  }

  void decrement() {
    if (counter==0){
      emit (CounterErrorState("value can't be -ve"));
    }
    else if (counter>0){
    counter--;
    emit(CounterSuccessState(counter));
    }
  }

  void reset() {
    counter = 0;
    emit(CounterSuccessState(counter));
  }
}
