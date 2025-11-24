import 'package:clinic_manager/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:clinic_manager/data/patient_dao.dart';
import 'package:clinic_manager/models/patient.dart';
import 'package:intl/intl.dart';

class PatientFormScreen extends StatefulWidget {
  final Patient? existing;
  const PatientFormScreen({super.key, this.existing});

  @override
  State<PatientFormScreen> createState() => _PatientFormScreenState();
}

class _PatientFormScreenState extends State<PatientFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _age = TextEditingController();
  final _gender = ValueNotifier<String?>(null);
  final _phone = TextEditingController();
  final _diagnosis = TextEditingController();
  final _dao = PatientDao();

  DateTime? _createdAt;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    if (e != null) {
      _name.text = e.name;
      if (e.age != null) _age.text = e.age.toString();
      _gender.value = e.gender;
      _phone.text = e.phone ?? '';
      _diagnosis.text = e.diagnosis ?? '';
      _createdAt = e.createdAt;
    } else {
      _createdAt = DateTime.now();
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _createdAt ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _createdAt = picked;
      });
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final p = Patient(
      id: widget.existing?.id,
      name: _name.text.trim(),
      age: _age.text.trim().isEmpty ? null : int.tryParse(_age.text.trim()),
      gender: _gender.value,
      phone: _phone.text.trim().isEmpty ? null : _phone.text.trim(),
      diagnosis: _diagnosis.text.trim().isEmpty ? null : _diagnosis.text.trim(),
      createdAt: _createdAt,
    );
    if (p.id == null) {
      await _dao.insert(p);
    } else {
      await _dao.update(p);
    }
    if (!mounted) return;
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final isEdit = widget.existing != null;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 0, 197, 197),
        title: Text(
          isEdit ? loc.editPatient : loc.addPatient,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          color: Colors.white,
          image: DecorationImage(
            image: AssetImage("assets/images/background.jpg"),
            fit: BoxFit.contain,
          ),
        ),
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              TextFormField(
                controller: _name,
                style: const TextStyle(fontSize: 22),
                decoration: InputDecoration(
                  labelText: loc.fullName,
                  labelStyle: const TextStyle(fontSize: 22),
                  border: const OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? loc.requiredField : null,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _age,
                      style: const TextStyle(fontSize: 22),
                      decoration: InputDecoration(
                        labelText: loc.age,
                        labelStyle: const TextStyle(fontSize: 18),
                        border: const OutlineInputBorder(),
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? loc.requiredField
                          : int.tryParse(v.trim()) == null
                          ? loc.invalidAge
                          : null,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ValueListenableBuilder<String?>(
                      valueListenable: _gender,
                      builder: (context, g, _) =>
                          DropdownButtonFormField<String>(
                            value: g,
                            style: const TextStyle(
                              fontSize: 22,
                              color: Colors.black,
                            ),
                            decoration: InputDecoration(
                              labelText: loc.gender,
                              labelStyle: const TextStyle(fontSize: 22),
                              border: const OutlineInputBorder(),
                            ),
                            items: [
                              DropdownMenuItem(
                                value: loc.male,
                                child: Text(loc.male),
                              ),
                              DropdownMenuItem(
                                value: loc.female,
                                child: Text(loc.female),
                              ),
                            ],
                            onChanged: (v) => _gender.value = v,
                          ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _phone,
                style: const TextStyle(fontSize: 22),
                decoration: InputDecoration(
                  labelText: loc.phone,
                  labelStyle: const TextStyle(fontSize: 22),
                  border: const OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v == null ||
                        v.trim().isEmpty ||
                        !RegExp(r'^\+?[0-9\s]+$').hasMatch(v.trim()))
                    ? loc.requiredField
                    : v.trim().length < 10
                    ? loc.invalidPhone
                    : null,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 16),
              // Registration Date Field
              if (!isEdit)
                TextFormField(
                  readOnly: true,
                  decoration: InputDecoration(
                    labelText: loc.registrationDate,
                    labelStyle: const TextStyle(fontSize: 22),
                    border: const OutlineInputBorder(),
                    suffixIcon: const Icon(Icons.calendar_today),
                  ),
                  controller: TextEditingController(
                    text: _createdAt != null
                        ? DateFormat.yMMMd().format(_createdAt!)
                        : '',
                  ),
                  onTap: _pickDate,
                  validator: (v) =>
                      v == null || v.isEmpty ? loc.requiredField : null,
                )
              else
                TextFormField(
                  readOnly: true,
                  decoration: InputDecoration(
                    labelText: loc.registrationDate,
                    labelStyle: const TextStyle(fontSize: 22),
                    border: const OutlineInputBorder(),
                    suffixIcon: const Icon(Icons.calendar_today),
                  ),
                  controller: TextEditingController(
                    text: _createdAt != null
                        ? DateFormat.yMMMd().format(_createdAt!)
                        : '',
                  ),
                ),
                
              const SizedBox(height: 16),
              TextFormField(
                controller: _diagnosis,
                style: const TextStyle(fontSize: 24),
                decoration: InputDecoration(
                  labelText: loc.diagnosis,
                  labelStyle: const TextStyle(fontSize: 22),
                  border: const OutlineInputBorder(),
                ),
                maxLines: 5,
              ),
              const SizedBox(height: 28),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: Text(
                      loc.cancel,
                      style: const TextStyle(fontSize: 22),
                    ),
                  ),
                  const SizedBox(width: 28),
                  FilledButton(
                    onPressed: _save,
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                    child: Text(
                      isEdit ? loc.save : loc.addPatient,
                      style: const TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
