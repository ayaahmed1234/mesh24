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
    required this.isOpen,
    required this.nextOpenDate,
    required this.hasSubmittedRecently,
    this.lastSubmittedAt,
  });

  final bool isOpen;
  final DateTime? nextOpenDate;
  final bool hasSubmittedRecently;
  final DateTime? lastSubmittedAt;

  bool get canSubmit => isOpen;
  bool get isAlreadySubmitted => !isOpen && hasSubmittedRecently;
  bool get isLocked => !isOpen && !hasSubmittedRecently;

  @override
  List<Object?> get props => [
    isOpen,
    nextOpenDate,
    hasSubmittedRecently,
    lastSubmittedAt,
  ];
}
