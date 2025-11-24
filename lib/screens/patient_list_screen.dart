import 'package:clinic_manager/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:clinic_manager/data/patient_dao.dart';
import 'package:clinic_manager/models/patient.dart';
import 'package:clinic_manager/screens/patient_form_screen.dart';
import 'package:clinic_manager/screens/patient_detail_screen.dart';

class PatientListScreen extends StatefulWidget {
  final void Function(Locale)? onLocaleChange;

  const PatientListScreen({super.key, this.onLocaleChange});

  @override
  State<PatientListScreen> createState() => _PatientListScreenState();
}

class _PatientListScreenState extends State<PatientListScreen> {
  final _dao = PatientDao();
  List<Patient> _patients = [];
  String _query = '';
  bool _loading = true;
  final TextEditingController _searchController = TextEditingController();
  String _sortOrder = 'name COLLATE NOCASE';
  
  

  Future<void> _load() async {
    setState(() => _loading = true);
    final list = await _dao.search(_query, orderBy: _sortOrder);
    setState(() {
      _patients = list;
      _loading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _openForm([Patient? p]) async {
    final changed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => PatientFormScreen(existing: p)),
    );
    if (changed == true) _load();
  }

  void _openDetail(Patient p) async {
    await Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => PatientDetailScreen(patient: p)));
    _load();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 75,
        backgroundColor: const Color.fromARGB(255, 0, 197, 197),
        title: Text(
          loc.appTitle,
          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w600),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.language, size: 36),
            onSelected: (value) {
              if (value == 'en') {
                widget.onLocaleChange?.call(const Locale('en'));
              } else if (value == 'ar') {
                widget.onLocaleChange?.call(const Locale('ar'));
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'en',
                child: Text(loc.english, style: const TextStyle(fontSize: 18)),
              ),
              PopupMenuItem(
                value: 'ar',
                child: Text(loc.arabic, style: const TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ],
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
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: _searchController,
                style: const TextStyle(fontSize: 22),
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: loc.search,
                  hintStyle: const TextStyle(fontSize: 22),
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.calendar_today),
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );
                      if (picked != null) {
                        final dateStr = picked.toIso8601String().split('T')[0];
                        _searchController.text = dateStr;
                        setState(() {
                          _query = dateStr;
                        });
                        _load();
                      }
                    },
                  ),
                ),
                onChanged: (v) {
                  setState(() {
                    _query = v;
                  });
                  _load();
                },
              ),
            ),
            // SORT DROPDOWN UNDER SEARCH FIELD
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 8.0,
                vertical: 4.0,
              ),
              child: Row(
                children: [
                  Text('${loc.sortBy}:', style: const TextStyle(fontSize: 18)),
                  const SizedBox(width: 8),
                  DropdownButton<String>(
                    value: _sortOrder,
                    items: [
                      DropdownMenuItem(
                        value: 'name COLLATE NOCASE',
                        child: Text(
                          loc.name,
                        ),
                      ),
                      DropdownMenuItem(
                        value: 'createdAt DESC',
                        child: Text(
                          loc.newest,
                        ),
                      ),
                      DropdownMenuItem(
                        value: 'createdAt ASC',
                        child: Text(
                          loc.oldest,
                        ),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          _sortOrder = value;
                        });
                        _load();
                      }
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : _patients.isEmpty
                  ? Center(
                      child: Text(
                        loc.noPatientsYet,
                        style: const TextStyle(fontSize: 26),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _patients.length,
                      itemBuilder: (context, i) {
                        final p = _patients[i];
                        return Card(
                          color: Colors.transparent,
                          elevation: 0,
                          margin: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          shape: RoundedRectangleBorder(
                            side: BorderSide(
                              color: Colors.grey.shade400,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            title: Text(
                              p.name,
                              style: const TextStyle(fontSize: 24),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  [
                                    if (p.age != null) '${loc.age}: ${p.age}',
                                    if (p.gender != null &&
                                        p.gender!.isNotEmpty)
                                      '${loc.gender}: ${p.gender}',
                                    if (p.phone != null && p.phone!.isNotEmpty)
                                      '${loc.phone}: ${p.phone}',
                                  ].join(' • '),
                                  style: const TextStyle(fontSize: 18),
                                ),
                                if (p.createdAt != null)
                                  Text(
                                    '${loc.registrationDate}: ${p.createdAt!.toLocal().toString().split(' ')[0]}',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Colors.black,
                                    ),
                                  ),
                              ],
                            ),
                            onTap: () => _openDetail(p),
                            trailing: PopupMenuButton<String>(
                              onSelected: (v) async {
                                if (v == 'edit') {
                                  _openForm(p);
                                } else if (v == 'delete') {
                                  final ok = await showDialog<bool>(
                                    context: context,
                                    builder: (_) => AlertDialog(
                                      title: Text(
                                        loc.deletePatientTitle,
                                        style: const TextStyle(fontSize: 20),
                                      ),
                                      content: Text(
                                        loc.deletePatientMessage,
                                        style: const TextStyle(fontSize: 20),
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context, false),
                                          child: Text(
                                            loc.cancel,
                                            style: const TextStyle(
                                              fontSize: 20,
                                            ),
                                          ),
                                        ),
                                        FilledButton(
                                          onPressed: () =>
                                              Navigator.pop(context, true),
                                          child: Text(
                                            loc.delete,
                                            style: const TextStyle(
                                              fontSize: 20,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                  if (ok == true && p.id != null) {
                                    await _dao.delete(p.id!);
                                    _load();
                                  }
                                }
                              },
                              itemBuilder: (context) => [
                                PopupMenuItem(
                                  value: 'edit',
                                  child: Text(
                                    loc.edit,
                                    style: const TextStyle(fontSize: 20),
                                  ),
                                ),
                                PopupMenuItem(
                                  value: 'delete',
                                  child: Text(
                                    loc.delete,
                                    style: const TextStyle(fontSize: 20),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(),
        icon: const Icon(Icons.add, size: 26),
        label: Text(loc.addPatient, style: const TextStyle(fontSize: 22)),
      ),
    );
  }
}
