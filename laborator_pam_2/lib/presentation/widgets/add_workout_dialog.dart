import 'package:flutter/material.dart';

class AddWorkoutDialog extends StatefulWidget {
  final Future<void> Function(
      String title,
      int calories,
      int durationMinutes,
      bool isPro,
      ) onSubmit;

  const AddWorkoutDialog({super.key, required this.onSubmit});

  @override
  State<AddWorkoutDialog> createState() => _AddWorkoutDialogState();
}

class _AddWorkoutDialogState extends State<AddWorkoutDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _caloriesController = TextEditingController(text: '250');
  final _durationController = TextEditingController(text: '45');
  bool _isPro = false;
  bool _saving = false;

  @override
  void dispose() {
    _titleController.dispose();
    _caloriesController.dispose();
    _durationController.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    await widget.onSubmit(
      _titleController.text.trim(),
      int.parse(_caloriesController.text.trim()),
      int.parse(_durationController.text.trim()),
      _isPro,
    );
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Adaugă program (HTTP POST)'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Titlu program'),
                validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Introduceți un titlu' : null,
              ),
              TextFormField(
                controller: _caloriesController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Calorii (kcal)'),
                validator: (v) =>
                (int.tryParse(v ?? '') == null) ? 'Număr invalid' : null,
              ),
              TextFormField(
                controller: _durationController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Durată (minute)'),
                validator: (v) =>
                (int.tryParse(v ?? '') == null) ? 'Număr invalid' : null,
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Program Pro'),
                value: _isPro,
                activeColor: const Color(0xFF20C766),
                onChanged: (val) => setState(() => _isPro = val),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context),
          child: const Text('Anulează'),
        ),
        ElevatedButton(
          onPressed: _saving ? null : _handleSave,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF20C766),
            foregroundColor: Colors.white,
          ),
          child: _saving
              ? const SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
          )
              : const Text('Trimite'),
        ),
      ],
    );
  }
}