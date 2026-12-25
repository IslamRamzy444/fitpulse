import 'package:fitpulse/core/constants/ui_constants.dart';
import 'package:fitpulse/core/validators/app_validators.dart';
import 'package:fitpulse/models/workout.dart';
import 'package:flutter/material.dart';

class AddWorkoutScreen extends StatefulWidget {
  const AddWorkoutScreen({super.key});

  @override
  State<AddWorkoutScreen> createState() => _AddWorkoutScreenState();
}

class _AddWorkoutScreenState extends State<AddWorkoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _durationController = TextEditingController();
  String? _selectedCategory;

  @override
  void dispose() {
    _nameController.dispose();
    _durationController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final newWorkout = Workout(
      name: _nameController.text.trim(),
      category: _selectedCategory!,
      durationMinutes: int.parse(_durationController.text.trim()),
    );
    Navigator.pop(context, newWorkout);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(UIConstants.addWorkoutTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nameController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: UIConstants.nameLabel,
                  hintText: UIConstants.nameHint,
                  prefixIcon: Icon(Icons.fitness_center_rounded),
                ),
                validator: Validators.validateWorkoutName,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                // ignore: deprecated_member_use
                value: _selectedCategory,
                decoration: const InputDecoration(
                  labelText: UIConstants.categoryLabel,
                  prefixIcon: Icon(Icons.category_rounded),
                ),
                items: UIConstants.categories
                    .map(
                      (category) => DropdownMenuItem(
                        value: category,
                        child: Text(category),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCategory = value;
                  });
                },
                validator: Validators.validateCategory,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _durationController,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                decoration: const InputDecoration(
                  labelText: UIConstants.durationLabel,
                  hintText: UIConstants.durationHint,
                  prefixIcon: Icon(Icons.timer_rounded),
                ),
                validator: Validators.validateDuration,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(UIConstants.saveButton),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
