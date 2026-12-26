import 'package:flutter/material.dart';

import '../data/seed_data.dart';
import '../state/directory_controller.dart';

class AddOrganizerScreen extends StatefulWidget {
  const AddOrganizerScreen({super.key, required this.controller});

  final DirectoryController controller;

  @override
  State<AddOrganizerScreen> createState() => _AddOrganizerScreenState();
}

class _AddOrganizerScreenState extends State<AddOrganizerScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _scheduleController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _neighbourhoodController =
      TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  String _selectedCategory = kWorkshopCategories.first;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _scheduleController.dispose();
    _locationController.dispose();
    _neighbourhoodController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  String? _requiredValidator(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  String? _phoneValidator(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Contact phone is required';
    }
    final digits = trimmed.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 7) {
      return 'Enter a valid phone number';
    }
    return null;
  }

  String? _emailValidator(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Contact email is required';
    }
    final emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailPattern.hasMatch(trimmed)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  void _submit() {
    final form = _formKey.currentState;
    if (form == null || !form.validate()) {
      return;
    }

    final created = widget.controller.addWorkshopOrganizer(
      name: _nameController.text,
      workshopCategory: _selectedCategory,
      description: _descriptionController.text,
      schedule: _scheduleController.text,
      location: _locationController.text,
      neighbourhood: _neighbourhoodController.text,
      contactPhone: _phoneController.text,
      contactEmail: _emailController.text,
    );

    Navigator.of(context).pop(created);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Workshop Organizer'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: <Widget>[
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: scheme.primaryContainer.withAlpha(140),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: <Widget>[
                  Icon(Icons.handyman_outlined, color: scheme.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'List a local workshop organizer so neighbours can discover sessions, schedules, and contact details.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Organizer Details',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: scheme.primary,
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _nameController,
              textInputAction: TextInputAction.next,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Organizer Name',
                hintText: 'e.g., Priya Sharma — Urban Sketchers',
                prefixIcon: Icon(Icons.person_outline_rounded),
              ),
              validator: (value) => _requiredValidator(value, 'Organizer name'),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              decoration: const InputDecoration(
                labelText: 'Workshop Category',
                prefixIcon: Icon(Icons.category_outlined),
              ),
              items: kWorkshopCategories.map((category) {
                return DropdownMenuItem<String>(
                  value: category,
                  child: Text(category),
                );
              }).toList(growable: false),
              onChanged: (value) {
                if (value == null) {
                  return;
                }
                setState(() {
                  _selectedCategory = value;
                });
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              minLines: 3,
              maxLines: 5,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Description',
                hintText:
                    'Briefly describe the workshops, skill level, and materials provided.',
                prefixIcon: Icon(Icons.description_outlined),
                alignLabelWithHint: true,
              ),
              validator: (value) => _requiredValidator(value, 'Description'),
            ),
            const SizedBox(height: 24),
            Text(
              'Neighbourhood & Schedule',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: scheme.primary,
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _neighbourhoodController,
              textInputAction: TextInputAction.next,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Neighbourhood',
                hintText: 'e.g., Maple Heights, Oakwood, Cedar Park',
                prefixIcon: Icon(Icons.map_outlined),
              ),
              validator: (value) => _requiredValidator(value, 'Neighbourhood'),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _locationController,
              textInputAction: TextInputAction.next,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Location / Venue',
                hintText: 'e.g., Community Center Room 3, Elm Road',
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
              validator: (value) => _requiredValidator(value, 'Location'),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _scheduleController,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Schedule',
                hintText: 'e.g., Saturdays, 4:00 PM – 6:00 PM',
                prefixIcon: Icon(Icons.schedule_outlined),
              ),
              validator: (value) => _requiredValidator(value, 'Schedule'),
            ),
            const SizedBox(height: 24),
            Text(
              'Contact Details',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: scheme.primary,
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Contact Phone',
                hintText: 'e.g., +91 98400 12345',
                prefixIcon: Icon(Icons.phone_outlined),
              ),
              validator: _phoneValidator,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.done,
              decoration: const InputDecoration(
                labelText: 'Contact Email',
                hintText: 'e.g., organizer@example.com',
                prefixIcon: Icon(Icons.email_outlined),
              ),
              validator: _emailValidator,
              onFieldSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: 28),
            FilledButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.check_rounded),
              label: const Padding(
                padding: EdgeInsets.symmetric(vertical: 14),
                child: Text('Save Workshop Organizer'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
