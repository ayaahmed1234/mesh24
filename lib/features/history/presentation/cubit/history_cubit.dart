import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/error_copy.dart';
import '../../domain/usecases/get_history_usecase.dart';
import 'history_state.dart';

class HistoryCubit extends Cubit<HistoryState> {
  HistoryCubit({required this._getHistoryUseCase})
    : super(const HistoryInitial());

  final GetHistoryUseCase _getHistoryUseCase;

  Future<void> loadHistory({bool simulateEmpty = false}) async {
    emit(const HistoryLoading());
    final result = await _getHistoryUseCase(simulateEmpty: simulateEmpty);
    result.fold(
      onSuccess: (items) {
        if (items.isEmpty) {
          emit(const HistoryEmpty());
        } else {
          emit(HistorySuccess(items));
        }
      },
      onFailure: (failure) => emit(
        HistoryError(
          failure.message,
          errorType: AppErrorType.fromFailure(failure),
        ),
      ),
    );
  }
}
