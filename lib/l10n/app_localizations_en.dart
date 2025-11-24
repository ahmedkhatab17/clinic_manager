// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Clinic Manager';

  @override
  String get addPatient => 'Add Patient';

  @override
  String get editPatient => 'Edit Patient';

  @override
  String get delete => 'Delete';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get fullName => 'Full Name';

  @override
  String get age => 'Age';

  @override
  String get gender => 'Gender';

  @override
  String get male => 'Male';

  @override
  String get female => 'Female';

  @override
  String get other => 'Other';

  @override
  String get phone => 'Phone';

  @override
  String get diagnosis => 'Diagnosis/Notes';

  @override
  String get patientDetails => 'Patient Details';

  @override
  String get noXraysYet => 'No X-rays yet. Tap \"Add X-ray\" to upload.';

  @override
  String get addXray => 'Add X-ray';

  @override
  String get xray => 'X-ray';

  @override
  String get deleteXrayTitle => 'Delete X-ray';

  @override
  String get deleteXrayMessage => 'Are you sure you want to delete this X-ray file?';

  @override
  String get patients => 'Patients';

  @override
  String get search => 'Search by name , phone or date';

  @override
  String get actions => 'Actions';

  @override
  String get edit => 'Edit';

  @override
  String get requiredField => 'This field is required';

  @override
  String get invalidPhone => 'Phone number must be at least 10 digits';

  @override
  String get invalidAge => 'Age must be a number';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get arabic => 'Arabic';

  @override
  String get activation => 'Activation';

  @override
  String get license => 'License';

  @override
  String get activate => 'Activate';

  @override
  String get activationRequired => 'Activation Required';

  @override
  String get activationSuccess => 'Activation successful!';

  @override
  String get activationFailed => 'Activation failed. Please try again.';

  @override
  String get noPatientsYet => 'No patients yet. Tap + to add.';

  @override
  String get deletePatientTitle => 'Delete patient';

  @override
  String get deletePatientMessage => 'Are you sure you want to delete this patient and all X-rays?';

  @override
  String get registrationDate => 'Registration Date';

  @override
  String get createdAt => 'Created At';

  @override
  String get sortBy => 'Sort by';

  @override
  String get name => 'Name';

  @override
  String get newest => 'Newest';

  @override
  String get oldest => 'Oldest';
}
