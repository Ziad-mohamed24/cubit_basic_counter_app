abstract class CounterState {}

// الحالة الابتدائية عند فتح الشاشة
class CounterInitialState extends CounterState {

}

// حالة التحميل (مثال عند جلب بيانات)
class CounterLoadingState extends CounterState {}

// حالة التحديث وتمرير القيمة الجديدة للواجهة
class CounterSuccessState extends CounterState {
  final int counter;
  CounterSuccessState(this.counter);
}

// حالة حدوث خطأ
class CounterErrorState extends CounterState {
  final String errorMessage;
  CounterErrorState(this.errorMessage);
}
