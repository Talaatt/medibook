import '../variant.dart';
bool _isEmpty(String? v) => v == null || v.trim().isEmpty;

String? validatePatientName(String? v) {
  if (_isEmpty(v)) return 'Enter the patient name';
  return null;
}

String? validatePhone(String? v) {
  if (_isEmpty(v)) return 'Enter a phone number';
  final phone = v!.trim();
  if (!RegExp(r'^\d{11}$').hasMatch(phone) || !phone.startsWith(phonePrefix)) {
    return 'Phone must be 11 digits and start with $phonePrefix';
  }
  return null;
}

String? validateDate(String? v) {
  if (_isEmpty(v)) return 'Choose a date';
  return null;
}

String? validateTime(String? v) {
  if (_isEmpty(v)) return 'Choose a time';
  return null;
}