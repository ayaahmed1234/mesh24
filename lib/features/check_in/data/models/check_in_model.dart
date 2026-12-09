import '../../domain/entities/check_in_entity.dart';

class CheckInModel extends CheckInEntity {
  const CheckInModel({
    required super.id,
    required super.mentalFatigue,
    required super.resourceAllocation,
    required super.submittedAt,
  });

  factory CheckInModel.fromJson(Map<String, dynamic> json) {
    return CheckInModel(
      id: json['id'] as String? ?? '',
      mentalFatigue: json['mental_fatigue'] as int? ?? 0,
      resourceAllocation: json['resource_allocation'] as int? ?? 1,
      submittedAt:
          DateTime.tryParse(json['submitted_at'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'mental_fatigue': mentalFatigue,
      'resource_allocation': resourceAllocation,
      'submitted_at': submittedAt.toIso8601String(),
    };
  }
}
