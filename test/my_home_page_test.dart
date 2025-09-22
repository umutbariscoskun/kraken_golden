import 'dart:async';
import 'package:alchemist/alchemist.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kraken_golden/counter_cubit.dart';
import 'package:kraken_golden/my_home_page.dart';
import 'package:mocktail/mocktail.dart';
import 'helpers/helpers.dart';

class MockCounterCubit extends MockCubit<CounterState> implements CounterCubit {}

void main() {
  group('MyHomePage', () {
    late Widget widget;
    late MockCounterCubit mockCounterCubit;

    setUp(() {
      mockCounterCubit = MockCounterCubit();
      whenListen(
        mockCounterCubit,
        Stream.fromIterable([const CounterState(count: 0)]),
        initialState: const CounterState(count: 0),
      );
      widget = const MyHomePage(title: 'Flutter Demo Home Page');
    });

    testWidgets('should display title and counter', (tester) async {
      await tester.pumpAppWithBloc(widget, counterCubit: mockCounterCubit);
      expect(find.text('Flutter Demo Home Page'), findsOneWidget);
      expect(find.text('You have pushed the button this many times:'), findsOneWidget);
      expect(find.text('0'), findsOneWidget);
      expect(find.byIcon(Icons.add), findsOneWidget);
    });

    testWidgets('should increment counter when FAB is tapped', (tester) async {
      await tester.pumpAppWithBloc(widget, counterCubit: mockCounterCubit);
      expect(find.text('0'), findsOneWidget);
      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();
      verify(() => mockCounterCubit.increment()).called(1);
    });

    group('Golden Tests', () {
      goldenTest(
        'should render MyHomePage with different device sizes',
        fileName: 'my_home_page_device_variants',
        tags: ['golden'],
        pumpBeforeTest: (tester) async {
          await tester.pump();
        },
        builder: () => GoldenTestGroup(
          children: [
            GoldenTestDeviceScenario(
              name: 'My Home Page',
              child: BlocProvider<CounterCubit>.value(
                value: mockCounterCubit,
                child: widget,
              ),
            ),
          ],
        ),
      );
    });
  });
}
