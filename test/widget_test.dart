import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mesh24/core/di/injection_container.dart';
import 'package:mesh24/features/check_in/domain/usecases/get_check_in_availability_usecase.dart';
import 'package:mesh24/main.dart';

void main() {
  setUpAll(() async {
    GoogleFonts.config.allowRuntimeFetching = false;
    await sl.reset();
    await initDependencies(useMockData: true);
  });

  testWidgets('SteadyApp renders splash placeholder without errors', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SteadyApp());
    await tester.pumpAndSettle();

    expect(find.text('Steady'), findsOneWidget);
  });

  test('GetCheckInAvailabilityUseCase opens for a new account with no previous check-in', () async {
    final useCase = sl<GetCheckInAvailabilityUseCase>();

    final result = await useCase(now: DateTime(2026, 12, 7));
    expect(result.isSuccess, isTrue);
    expect(result.dataOrNull?.isOpen, isTrue);
    expect(result.dataOrNull?.nextOpenDate, isNull);
    expect(result.dataOrNull?.hasSubmittedRecently, isFalse);
  });
}
