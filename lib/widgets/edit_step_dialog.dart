// lib/widgets/edit_step_dialog.dart

import 'package:flutter/material.dart';
import 'package:swiss_milkshakes/models/blend_profile/blend_profile_model.dart';

class EditStepDialog extends StatefulWidget {
  final BlendStep step;

  const EditStepDialog({super.key, required this.step});

  @override
  _EditStepDialogState createState() => _EditStepDialogState();
}

class _EditStepDialogState extends State<EditStepDialog> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _speedController;
  late TextEditingController _positionController;
  late TextEditingController _velocityController;
  late TextEditingController _dwellTimeController;

  late bool _heaterControlCmd;
  late bool _blendingMotorCmd;
  late bool _waterFillingCmd;

  @override
  void initState() {
    super.initState();
    _speedController = TextEditingController(
      text: widget.step.blendingMotorSpeed.toString(),
    );
    _positionController = TextEditingController(
      text: widget.step.setPosition.toString(),
    );
    _velocityController = TextEditingController(
      text: widget.step.linearMotorVelocity.toString(),
    );
    _dwellTimeController = TextEditingController(
      text: widget.step.dwellTime.toString(),
    );
    _heaterControlCmd = widget.step.heaterControlCmd;
    _blendingMotorCmd = widget.step.blendingMotorCmd;
    _waterFillingCmd = widget.step.waterFillingCmd;
  }

  @override
  void dispose() {
    _speedController.dispose();
    _positionController.dispose();
    _velocityController.dispose();
    _dwellTimeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Edit Step ${widget.step.stepNumber}'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _speedController,
                decoration: const InputDecoration(
                  labelText: 'Motor Speed (RPM)',
                ),
                keyboardType: TextInputType.number,
              ),
              TextFormField(
                controller: _positionController,
                decoration: const InputDecoration(labelText: 'Set Position'),
                keyboardType: TextInputType.number,
              ),
              TextFormField(
                controller: _velocityController,
                decoration: const InputDecoration(
                  labelText: 'Linear Motor Velocity',
                ),
                keyboardType: TextInputType.number,
              ),
              TextFormField(
                controller: _dwellTimeController,
                decoration: const InputDecoration(labelText: 'Dwell Time (ms)'),
                keyboardType: TextInputType.number,
              ),
              SwitchListTile(
                title: const Text('Heater Control'),
                value: _heaterControlCmd,
                onChanged: (bool value) {
                  setState(() => _heaterControlCmd = value);
                },
              ),
              SwitchListTile(
                title: const Text('Blending Motor'),
                value: _blendingMotorCmd,
                onChanged: (bool value) {
                  setState(() => _blendingMotorCmd = value);
                },
              ),
              SwitchListTile(
                title: const Text('Water Filling'),
                value: _waterFillingCmd,
                onChanged: (bool value) {
                  setState(() => _waterFillingCmd = value);
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              final updatedStep = widget.step.copyWith(
                blendingMotorSpeed: int.tryParse(_speedController.text) ?? 0,
                setPosition: int.tryParse(_positionController.text) ?? 0,
                linearMotorVelocity:
                    int.tryParse(_velocityController.text) ?? 0,
                dwellTime: int.tryParse(_dwellTimeController.text) ?? 0,
                heaterControlCmd: _heaterControlCmd,
                blendingMotorCmd: _blendingMotorCmd,
                waterFillingCmd: _waterFillingCmd,
              );
              Navigator.of(context).pop(updatedStep);
            }
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
