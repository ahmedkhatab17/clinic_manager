# Clinic Manager

Clinic Manager is a Flutter application designed to help clinics manage patient records and X-ray files efficiently. The app allows you to add, edit, and view patient information, as well as upload and manage X-ray images for each patient.

## Features

- Add, edit, and delete patient records
- Store patient details: name, age, gender, phone, diagnosis/notes
- Upload, view, and delete X-ray files associated with each patient
- Simple and intuitive user interface
- Local data storage (using SQLite or similar, see `db.dart`)

## Screenshots

<!-- Add screenshots here if available -->

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- Dart SDK (comes with Flutter)
- A device or emulator to run the app

### Installation

1. **Clone the repository:**
   ```sh
   git clone https://github.com/yourusername/clinic_manager.git
   cd clinic_manager
   ```

2. **Install dependencies:**
   ```sh
   flutter pub get
   ```

3. **Run the app:**
   ```sh
   flutter run
   ```

## Project Structure

```
lib/
  data/
    db.dart            # Database helper and initialization
    patient_dao.dart   # Data access for patients
    xray_dao.dart      # Data access for X-rays
  models/
    patient.dart       # Patient model
    xray.dart          # X-ray model
  screens/
    patient_list_screen.dart   # List all patients
    patient_form_screen.dart   # Add/edit patient
    patient_detail_screen.dart # Patient details and X-rays
  widgets/
    xray_grid.dart     # Widget to display X-ray images
  main.dart            # App entry point
```

## Usage

- **Add Patient:** Tap the "+" button to add a new patient.
- **Edit Patient:** Tap on a patient in the list to edit their details.
- **Manage X-rays:** In the patient detail screen, upload or delete X-ray files for the selected patient.

## Contributing

Contributions are welcome! Please open issues or submit pull requests for improvements or bug fixes.

## License

This project is licensed under the MIT License.

---

*Made with Flutter*