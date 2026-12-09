import 'package:equatable/equatable.dart';

class CheckInEntity extends Equatable {
  const CheckInEntity({
    required this.id,
    required this.mentalFatigue,
    required this.resourceAllocation,
    required this.submittedAt,
  });

  final String id;
  final int mentalFatigue;
  final int resourceAllocation;
  final DateTime submittedAt;

  @override
  List<Object?> get props => [
    id,
    mentalFatigue,
    resourceAllocation,
    submittedAt,
  ];
}

class CheckInAvailabilityEntity extends Equatable {
  const CheckInAvailabilityEntity({
    required this.isWindowOpen,
    required this.hasSubmittedThisWeek,
    required this.nextOpenDate,
    this.lastSubmittedAt,
  });

  final bool isWindowOpen;
  final bool hasSubmittedThisWeek;
  final DateTime nextOpenDate;
  final DateTime? lastSubmittedAt;

  bool get canSubmit => isWindowOpen && !hasSubmittedThisWeek;
  bool get isLocked => !canSubmit;

  @override
  List<Object?> get props => [
    isWindowOpen,
    hasSubmittedThisWeek,
    nextOpenDate,
    lastSubmittedAt,
  ];
}
