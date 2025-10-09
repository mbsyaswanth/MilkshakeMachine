import 'package:swiss_milkshakes/models/blend_profile/blend_profile_model.dart';

class ModbusMapper {
  /// Converts the List<BlendStep> into a flat List<int> of register values.
  List<int> mapStepsToRegisters(BlendProfile profile) {
    final List<int> registerValues = [];

    // The PIC expects the registers in a contiguous, specific order:
    // Global parameters (if not sent separately)
    // registerValues.add(profile.heaterTime);
    // registerValues.add(profile.washingTime);
    // registerValues.add(profile.fillingTime);
    // Note: Step Count is often sent separately or implicitly. We'll send it
    // in the main sequence command.

    //sort steps by step number. profile.steps is not modifiable, so we create a copy
    final List<BlendStep> profileSteps = List.from(profile.steps);
    profileSteps.sort((a, b) => a.stepNumber.compareTo(b.stepNumber));

    // profile.steps.sort((a, b) => a.stepNumber.compareTo(b.stepNumber));

    // Sequence Steps
    for (var step in profileSteps) {
      registerValues.add(step.stepNumber);
      registerValues.add(step.blendingMotorSpeed);
      registerValues.add(step.setPosition);
      registerValues.add(step.linearMotorVelocity);
      registerValues.add(step.dwellTime);

      // Booleans are converted to 1 (TRUE) or 0 (FALSE) for the PIC register
      registerValues.add(step.heaterControlCmd ? 1 : 0);
      registerValues.add(step.blendingMotorCmd ? 1 : 0);
      registerValues.add(step.waterFillingCmd ? 1 : 0);
    }

    return registerValues;
  }
}
