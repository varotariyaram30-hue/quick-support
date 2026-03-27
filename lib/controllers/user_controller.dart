import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/firebase_service.dart';

class UserController extends ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();

  List<UserModel> _agents = [];
  List<UserModel> _customers = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<UserModel> get agents => _agents;
  List<UserModel> get customers => _customers;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  Future<void> loadCustomers() async {
    try {
      _isLoading = true;
      notifyListeners();

      _customers = await _firebaseService.getCustomers();
      _errorMessage = null;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadAgents() async {
    try {
      _isLoading = true;
      notifyListeners();

      _agents = await _firebaseService.getAgents();
      _errorMessage = null;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<UserModel?> getUserById(String userId) async {
    try {
      return await _firebaseService.getUser(userId);
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return null;
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
