// File: blending_state_model.dart

import 'package:freezed_annotation/freezed_annotation.dart';

part 'blending_state_model.freezed.dart';

@freezed
abstract class BlendingState with _$BlendingState {
  const factory BlendingState({
    required int
    machineState, // Maps to PIC register 40050 (0=Idle, 1=Running, 2=Fault)
    required int currentStep, // Maps to PIC register 40051 (1-9)
    required String activeProfileName,
    required String activeProfileId,
    required bool isConnected,
    required String lastError,
  }) = _BlendingState;

  factory BlendingState.initial() => const BlendingState(
    machineState: 0,
    currentStep: 0,
    activeProfileName: '',
    activeProfileId: '',
    isConnected: false,
    lastError: '',
  );
}
