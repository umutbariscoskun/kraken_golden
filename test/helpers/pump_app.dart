import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kraken_golden/counter_cubit.dart';

extension PumpApp on WidgetTester {
  Future<void> pumpAppWithBloc(Widget widget, {required CounterCubit counterCubit}) async {
    await pumpWidget(BlocProvider.value(
      value: counterCubit,
      child: MaterialApp(
        home: widget,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
      ),
    ));
  }

  Future<void> pumpApp(Widget widget) async {
    await pumpWidget(
      MaterialApp(
        home: widget,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
      ),
    );
  }
}
