import 'package:flutter/material.dart';

import '../models/user_model.dart';

class UserProfileProvider with ChangeNotifier {
  int? _salary = 0;
  String? _job = "";

  int? get salary => _salary;
  String? get job => _job;

  // Supabase'den alınan veriyi yükleme
  void setSalary(salary) {
    _salary = salary;
    notifyListeners(); // Dinleyen widget'ları günceller
  }
  void setJob(job){
    _job = job;
    notifyListeners();
  }

}
