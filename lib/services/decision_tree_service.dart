import 'package:easy_manage/utils/decision_tree.dart';

class DecisionTreeService {


  static List<String> getInvestmentAdvice(String risk, String debt, String income, String inflation) {
    // Karar ağacını kullanarak ilgili tavsiyeleri alıyoruz
    var recommendations = DecisionTree.decisionTree['decisionTree'][risk][debt][income][inflation];

    // Eğer tavsiye yoksa, uygun bulunamadı mesajı döndürüyoruz
    if (recommendations == null || recommendations.isEmpty) {
      return ["Uygun tavsiye bulunamadı."];
    }

    // Tavsiyeleri döndürüyoruz
    return recommendations;
  }
}