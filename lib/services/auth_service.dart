import 'package:flutter/foundation.dart';

class AuthService extends ChangeNotifier {
  bool _isLoggedIn = false;
  bool _isLoading = false;
  String? _error;
  String _userName = '';
  String _userEmail = '';
  String? _userPhoto;
  bool _isBA = false;
  bool _hasPaidSubscription = false;
  int _penaltyCount = 0;

  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get userName => _userName;
  String get userEmail => _userEmail;
  String? get userPhoto => _userPhoto;
  bool get isBA => _isBA;
  bool get hasPaidSubscription => _hasPaidSubscription;
  int get penaltyCount => _penaltyCount;
  bool get canBid => _hasPaidSubscription && _penaltyCount < 3;

  Future<bool> signIn(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    if (email.isEmpty || password.isEmpty) {
      _error = 'Please enter email and password';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    _isLoggedIn = true;
    _userEmail = email;
    _userName = email.split('@').first;
    _userPhoto = 'https://i.pravatar.cc/150?u=$email';
    _hasPaidSubscription = true;
    _isLoading = false;
    notifyListeners();
    return true;
  }

  Future<bool> signUp(String name, String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      _error = 'Please fill in all fields';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    _isLoggedIn = true;
    _userName = name;
    _userEmail = email;
    _userPhoto = 'https://i.pravatar.cc/150?u=$email';
    _hasPaidSubscription = false;
    _isLoading = false;
    notifyListeners();
    return true;
  }

  Future<void> signOut() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 500));

    _isLoggedIn = false;
    _userName = '';
    _userEmail = '';
    _userPhoto = null;
    _isBA = false;
    _hasPaidSubscription = false;
    _penaltyCount = 0;
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> paySubscription() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));

    _hasPaidSubscription = true;
    _isLoading = false;
    notifyListeners();
    return true;
  }

  void addPenalty() {
    _penaltyCount++;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}