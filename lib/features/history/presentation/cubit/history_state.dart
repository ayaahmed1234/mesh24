import 'package:equatable/equatable.dart';

import '../../../../core/error/error_copy.dart';
import '../../domain/entities/history_item_entity.dart';

sealed class HistoryState extends Equatable {
  const HistoryState();

  @override
  List<Object?> get props => [];
}

final class HistoryInitial extends HistoryState {
  const HistoryInitial();
}

final class HistoryLoading extends HistoryState {
  const HistoryLoading();
}

final class HistorySuccess extends HistoryState {
  const HistorySuccess(this.items);

  final List<HistoryItemEntity> items;

  @override
  List<Object?> get props => [items];
}

final class HistoryEmpty extends HistoryState {
  const HistoryEmpty();
}

final class HistoryError extends HistoryState {
  const HistoryError(
    this.message, {
    this.errorType = AppErrorType.generic,
  });

  final String message;
  final AppErrorType errorType;

  @override
  List<Object?> get props => [message, errorType];
}
