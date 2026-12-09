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

  test('GetCheckInAvailabilityUseCase returns open on Thursday and locked on Monday', () async {
    final useCase = sl<GetCheckInAvailabilityUseCase>();

    // 2026-12-10 is Thursday
    final thursdayResult = await useCase(now: DateTime(2026, 12, 10));
    expect(thursdayResult.isSuccess, isTrue);
    expect(thursdayResult.dataOrNull?.isWindowOpen, isTrue);

    // 2026-12-07 is Monday
    final mondayResult = await useCase(now: DateTime(2026, 12, 7));
    expect(mondayResult.isSuccess, isTrue);
    expect(mondayResult.dataOrNull?.isWindowOpen, isFalse);
  });
}
