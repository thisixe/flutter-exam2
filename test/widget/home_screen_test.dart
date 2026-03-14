import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_app/core/localization/app_localizations.dart';
import 'package:my_app/presentation/blocs/history/history_cubit.dart';
import 'package:my_app/presentation/blocs/history/history_state.dart';
import 'package:my_app/presentation/screens/home_screen.dart';

class MockHistoryCubit extends MockCubit<HistoryState> implements HistoryCubit {}

void main() {
  late MockHistoryCubit mockHistoryCubit;

  setUp(() {
    mockHistoryCubit = MockHistoryCubit();
  });

  Widget createWidgetUnderTest() {
    return MaterialApp(
      localizationsDelegates: const [
        AppLocalizationsDelegate(),
      ],
      supportedLocales: const [
        Locale('en'),
      ],
      home: BlocProvider<HistoryCubit>.value(
        value: mockHistoryCubit,
        child: const HomeScreen(),
      ),
    );
  }

  group('HomeScreen Widget Test', () {
    testWidgets('should display welcome message and scan CTA', (WidgetTester tester) async {
      when(() => mockHistoryCubit.state).thenReturn(HistoryLoading());
      when(() => mockHistoryCubit.loadMedications()).thenAnswer((_) async {});

      await tester.pumpWidget(createWidgetUnderTest());
      await tester.pumpAndSettle();

      expect(find.text('Welcome Back'), findsOneWidget);
      expect(find.text('Medication Scanner'), findsOneWidget);
      expect(find.text('Scan Medication'), findsOneWidget);
    });

    testWidgets('should display empty storage message when state is HistoryEmpty', (WidgetTester tester) async {
      when(() => mockHistoryCubit.state).thenReturn(HistoryEmpty());
      when(() => mockHistoryCubit.loadMedications()).thenAnswer((_) async {});

      await tester.pumpWidget(createWidgetUnderTest());
      await tester.pumpAndSettle();

      expect(find.text('Start scanning to build your history'), findsOneWidget);
    });
  });
}
