import 'package:api_practic_here/Api_service.dart';
import 'package:flutter/material.dart';
import 'modle.dart';

class ApiProvider extends ChangeNotifier {
  final ApiService _service = ApiService();

  List<UserModel> _users = [];
  bool isLoading = false;

  List<UserModel> get users => _users;

  Future<void> fetchUsers() async {
    isLoading = true;
    notifyListeners();

    _users = await _service.getUsers();

    isLoading = false;
    notifyListeners();
  }
}
