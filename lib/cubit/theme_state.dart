abstract class ThemeState {}

class ThemeInitialState extends ThemeState {}

class ThemeChangeState extends ThemeState {
  final bool isDark;
  ThemeChangeState(this.isDark);
}
