import 'package:flutter/material.dart';
import 'package:task/model/user.dart';
import 'package:task/service/api_service.dart';

class ProviderController extends ChangeNotifier {
  ApiService apiService = ApiService();
  List<User> users = [];
  bool isLoading = false;

  Future<void> getData() async {
    try {
      isLoading = true;
      notifyListeners();
      final data = await apiService.getUser();
      users = data;
    } catch (e) {
      print('error$e');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
