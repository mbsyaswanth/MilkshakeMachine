// lib/pages/profile_details_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';
import 'package:swiss_milkshakes/models/blend_profile/blend_profile_model.dart';
import 'package:swiss_milkshakes/state/blend_profile_state/blend_profile_provider.dart';
import 'package:swiss_milkshakes/widgets/edit_step_dialog.dart';

class ProfileDetailsPage extends ConsumerStatefulWidget {
  final String? profileId;

  const ProfileDetailsPage({super.key, this.profileId});

  @override
  ConsumerState<ProfileDetailsPage> createState() => _ProfileDetailsPageState();
}

class _ProfileDetailsPageState extends ConsumerState<ProfileDetailsPage> {
  final _formKey = GlobalKey<FormState>();
  final _uuid = const Uuid();

  late BlendProfile _currentProfile;
  late TextEditingController _nameController;
  late TextEditingController _descriptionController;
  late TextEditingController _qrCodeIdentifierController;
  late TextEditingController _imageUrlController;
  late TextEditingController _heaterTimeController;
  late TextEditingController _washingTimeController;
  late TextEditingController _fillingTimeController;

  @override
  void initState() {
    super.initState();
    final profiles = ref.read(blendProfileProvider);
    if (widget.profileId == 'new') {
      _currentProfile = BlendProfile(
        id: _uuid.v4(),
        name: '',
        profileType: ProfileType.blend,
        steps: [],
        heaterTime: 3000,
        washingTime: 5000,
        fillingTime: 500,
      );
    } else {
      _currentProfile = profiles.firstWhere((p) => p.id == widget.profileId);
    }

    _nameController = TextEditingController(text: _currentProfile.name);
    _descriptionController = TextEditingController(
      text: _currentProfile.description,
    );
    _qrCodeIdentifierController = TextEditingController(
      text: _currentProfile.description,
    );
    _imageUrlController = TextEditingController(text: _currentProfile.imageUrl);
    _heaterTimeController = TextEditingController(
      text: _currentProfile.heaterTime.toString(),
    );
    _washingTimeController = TextEditingController(
      text: _currentProfile.washingTime.toString(),
    );
    _fillingTimeController = TextEditingController(
      text: _currentProfile.fillingTime.toString(),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _qrCodeIdentifierController.dispose();
    _imageUrlController.dispose();
    _heaterTimeController.dispose();
    _washingTimeController.dispose();
    _fillingTimeController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final notifier = ref.read(blendProfileProvider.notifier);
      final newProfile = _currentProfile.copyWith(
        name: _nameController.text,
        description: _descriptionController.text,
        imageUrl: _imageUrlController.text,
        heaterTime: int.tryParse(_heaterTimeController.text) ?? 3000,
        washingTime: int.tryParse(_washingTimeController.text) ?? 5000,
        fillingTime: int.tryParse(_fillingTimeController.text) ?? 500,
      );

      if (widget.profileId == 'new') {
        notifier.createProfile(newProfile);
      } else {
        notifier.updateProfile(newProfile);
      }
      context.pop();
    }
  }

  void _addStep() {
    final newStep = BlendStep(
      stepNumber: _currentProfile.steps.length + 1,
      blendingMotorSpeed: 1000,
      dwellTime: 2000,
      setPosition: 0,
    );

    setState(() {
      _currentProfile = _currentProfile.copyWith(
        steps: [..._currentProfile.steps, newStep],
      );
    });
  }

  void _editStep(int index) async {
    final updatedStep = await showDialog<BlendStep>(
      context: context,
      builder: (context) => EditStepDialog(step: _currentProfile.steps[index]),
    );

    if (updatedStep != null) {
      setState(() {
        final updatedSteps = List<BlendStep>.from(_currentProfile.steps);
        updatedSteps[index] = updatedStep;
        _currentProfile = _currentProfile.copyWith(steps: updatedSteps);
      });
    }
  }

  // For reordering steps
  void _onReorder(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) {
      newIndex -= 1;
    }

    final updatedSteps = List<BlendStep>.from(_currentProfile.steps);
    final BlendStep stepToMove = updatedSteps.removeAt(oldIndex);
    updatedSteps.insert(newIndex, stepToMove);

    setState(() {
      _currentProfile = _currentProfile.copyWith(steps: updatedSteps);
    });
  }

  // Delete step
  void _onDeleteStep(int index) {
    setState(() {
      final updatedSteps = List<BlendStep>.from(_currentProfile.steps);
      updatedSteps.removeAt(index);
      _currentProfile = _currentProfile.copyWith(steps: updatedSteps);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.profileId == 'new' ? 'New Profile' : _currentProfile.name,
        ),
        actions: [
          IconButton(icon: const Icon(Icons.save), onPressed: _saveProfile),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'General Information',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const Divider(),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Profile Name'),
                validator: (value) =>
                    value!.isEmpty ? 'Name cannot be empty' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description (Optional)',
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _qrCodeIdentifierController,
                decoration: const InputDecoration(
                  labelText: 'QR Code Identifier (Optional)',
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _imageUrlController,
                decoration: const InputDecoration(
                  labelText: 'Image URL (Optional)',
                ),
              ),
              const SizedBox(height: 32),

              const Text(
                'Global Parameters',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const Divider(),
              TextFormField(
                controller: _heaterTimeController,
                decoration: const InputDecoration(
                  labelText: 'Heater Time (ms)',
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _washingTimeController,
                decoration: const InputDecoration(
                  labelText: 'Washing Time (ms)',
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _fillingTimeController,
                decoration: const InputDecoration(
                  labelText: 'Filling Time (ms)',
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 32),

              // Blending Steps with Drag-and-Drop
              const Text(
                'Blending Steps',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const Divider(),
              SizedBox(
                height: 250,
                child: ReorderableListView.builder(
                  key: const Key('reorderable_steps_list'),
                  itemCount: _currentProfile.steps.length,
                  onReorder: _onReorder,
                  itemBuilder: (context, index) {
                    final step = _currentProfile.steps[index];
                    return Card(
                      key: ValueKey(
                        step.stepNumber,
                      ), // Unique key for reordering
                      child: ListTile(
                        leading: CircleAvatar(child: Text('${index + 1}')),
                        title: Text('Speed: ${step.blendingMotorSpeed} RPM'),
                        subtitle: Text(
                          'Dwell: ${step.dwellTime}ms, Position: ${step.setPosition}',
                        ),
                        onTap: () => _editStep(index),
                        trailing: IconButton(
                          onPressed: () => _onDeleteStep(index),
                          icon: const Icon(Icons.delete),
                          color: Colors.red,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _addStep,
                icon: const Icon(Icons.add),
                label: const Text('Add Step'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
