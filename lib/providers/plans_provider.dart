import 'package:flutter/widgets.dart';

class PlansProvider with ChangeNotifier {
  int? _plan_index = 0;

  int? get plan_index => _plan_index;

  void updatePlan(int index) {
    if (index != null) {
      _plan_index = index;
      notifyListeners();
    }
  }
}
