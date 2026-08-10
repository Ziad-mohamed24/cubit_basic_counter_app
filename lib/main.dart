import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/counter_cubit.dart';
import 'cubit/counter_state.dart';
import 'cubit/theme_state.dart';
import 'cubit/theme_cubit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => CounterCubit()),
        BlocProvider(create: (context) => ThemeCubit()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, state) {
          bool isDark = false;
          if (state is ThemeChangeState) {
            isDark = state.isDark;
          }
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: isDark ? ThemeData.dark() : ThemeData.light(),
            home: const CounterPage(),
          );
        },
      ),
    );
  }
}

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [const Color(0xFF1F1C2C), const Color(0xFF928DAB)]
              : [const Color(0xFFA8EDEA), const Color(0xFFFED6E3)],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Cubit Advanced Example'),
          elevation: 0,
          actions: [
            IconButton(
              icon: const Icon(Icons.brightness_6),
              onPressed: () => context.read<ThemeCubit>().change(),
            ),
            //SizedBox(width: 10,)
          ],
        ),
        body: Center(
          child: BlocConsumer<CounterCubit, CounterState>(
            listener: (context, state) {
              if (state is CounterErrorState) {
                //ScaffoldMessenger.of(context).clearSnackBars();
                ScaffoldMessenger.of(context).showSnackBar(
                  (SnackBar(
                    content: Text(
                      state.errorMessage,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    duration: const Duration(milliseconds: 800),
                  )),
                );
              }
            },
            builder: (context, state) {
              if (state is CounterSuccessState) {
                return Text(
                  '${state.counter}',
                  style: const TextStyle(fontSize: 40),
                );
              } else if (state is CounterLoadingState) {
                return const CircularProgressIndicator();
              } else {
                return const Text('0', style: TextStyle(fontSize: 40));
              }
            },
          ),
        ),
        floatingActionButton: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            FloatingActionButton(
              onPressed: () => context.read<CounterCubit>().increment(),
              child: const Icon(Icons.add),
            ),
            const SizedBox(height: 10),
            FloatingActionButton(
              onPressed: () => context.read<CounterCubit>().decrement(),
              child: const Icon(Icons.remove),
            ),
            const SizedBox(height: 10),
            FloatingActionButton(
              onPressed: () => context.read<CounterCubit>().reset(),
              child: const Icon(Icons.refresh),
            ),
          ],
        ),
      ),
    );
  }
}
