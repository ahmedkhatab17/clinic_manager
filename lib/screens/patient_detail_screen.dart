import 'package:clinic_manager/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:clinic_manager/models/patient.dart';
import 'package:clinic_manager/data/xray_dao.dart';
import 'package:clinic_manager/models/xray.dart';
import 'package:clinic_manager/widgets/xray_grid.dart';
import 'package:intl/intl.dart';

class PatientDetailScreen extends StatefulWidget {
  final Patient patient;
  const PatientDetailScreen({super.key, required this.patient});

  @override
  State<PatientDetailScreen> createState() => _PatientDetailScreenState();
}

class _PatientDetailScreenState extends State<PatientDetailScreen> {
  final _xrayDao = XRayDao();
  List<XRay> _xrays = [];
  bool _loading = true;

  Future<void> _load() async {
    setState(() => _loading = true);
    final list = await _xrayDao.forPatient(widget.patient.id!);
    setState(() {
      _xrays = list;
      _loading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _addXray() async {
    final x = await _xrayDao.addFromPicker(widget.patient.id!);
    if (x != null) _load();
  }

  Future<void> _deleteXray(XRay x) async {
    final loc = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(loc.deleteXrayTitle),
        content: Text(loc.deleteXrayMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(loc.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(loc.delete),
          ),
        ],
      ),
    );
    if (ok == true) {
      await _xrayDao.delete(x.id!);
      _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final p = widget.patient;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 0, 197, 197),
        title: Text(
          loc.patientDetails,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
        ),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,

                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p.name,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 12,
                              runSpacing: 8,
                              children: [
                                if (p.age != null)
                                  Chip(
                                    label: Text(
                                      '${loc.age}: ${p.age}',
                                      style: const TextStyle(fontSize: 18),
                                    ),
                                  ),
                                if (p.gender != null && p.gender!.isNotEmpty)
                                  Chip(
                                    label: Text(
                                      '${loc.gender}: ${p.gender}',
                                      style: const TextStyle(fontSize: 18),
                                    ),
                                  ),
                                if (p.phone != null && p.phone!.isNotEmpty)
                                  Chip(
                                    label: Text(
                                      '${loc.phone}: ${p.phone}',
                                      style: const TextStyle(fontSize: 18),
                                    ),
                                  ),
                                  if (p.createdAt != null)
                                  Chip(
                                    label: Text(
                                      '${loc.registrationDate}: ${DateFormat.yMMMd().format(p.createdAt!)}',
                                      style: const TextStyle(fontSize: 18),
                                    ),
                                  ),
                                const SizedBox(height: 12),
                              ],
                            ),
                            if (p.diagnosis != null &&
                                p.diagnosis!.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              Text(
                                '${loc.diagnosis}:',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                p.diagnosis!,
                                style: const TextStyle(fontSize: 20),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // X-ray Section
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${loc.xray} (${_xrays.length})',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          FilledButton.icon(
                            onPressed: _addXray,
                            icon: const Icon(Icons.upload),
                            label: Text(
                              loc.addXray,
                              style: const TextStyle(fontSize: 18),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      _xrays.isEmpty
                          ? Center(child: Text(loc.noXraysYet))
                          : XRayGrid(xrays: _xrays, onDelete: _deleteXray),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}
