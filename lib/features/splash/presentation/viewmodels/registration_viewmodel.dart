import 'package:flutter/material.dart';

import '../models/registration_model.dart';

class RegistrationViewModel extends ChangeNotifier {
  RegistrationModel _model = const RegistrationModel();
  bool _isLoading = false;
  String? _errorMessage;

  RegistrationModel get model => _model;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  String get formattedDateOfBirth {
    if (_model.dateOfBirth == null) return '';
    final d = _model.dateOfBirth!;
    final day = d.day.toString().padLeft(2, '0');
    final month = d.month.toString().padLeft(2, '0');
    final year = d.year.toString();
    return '$day / $month / $year';
  }

  void updateFullName(String value) {
    _model = _model.copyWith(fullName: value);
    _errorMessage = null;
    notifyListeners();
  }

  void updateDateOfBirth(DateTime date) {
    _model = _model.copyWith(dateOfBirth: date);
    _errorMessage = null;
    notifyListeners();
  }

  void updatePlace(String value) {
    _model = _model.copyWith(place: value);
    _errorMessage = null;
    notifyListeners();
  }

  void updateQualification(String value) {
    _model = _model.copyWith(educationalQualification: value);
    _errorMessage = null;
    notifyListeners();
  }

  String? validateFullName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your full name';
    }
    if (value.trim().length < 2) {
      return 'Full name must be at least 2 characters';
    }
    return null;
  }

  String? validateDateOfBirth(String? value) {
    if (_model.dateOfBirth == null) {
      return 'Please select your date of birth';
    }
    return null;
  }

  String? validatePlace(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your place or city';
    }
    return null;
  }

  String? validateQualification(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your educational qualification';
    }
    return null;
  }

  Future<bool> register() async {
    if (!_model.isValid) {
      _errorMessage = 'Please fill in all required fields accurately';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulate network registration delay
      await Future<void>.delayed(const Duration(milliseconds: 700));
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Registration failed. Please try again.';
      notifyListeners();
      return false;
    }
  }
}
