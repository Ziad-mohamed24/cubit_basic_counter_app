import 'package:flutter_bloc/flutter_bloc.dart';
import "theme_state.dart";

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(ThemeInitialState());

  bool isDark = false;
  void change() {
    if (isDark == false) {
      isDark = true;
      emit(ThemeChangeState(isDark));
    }
    else if (isDark == true) {
      isDark = false;
      emit(ThemeChangeState(isDark));
    }
  }
}
