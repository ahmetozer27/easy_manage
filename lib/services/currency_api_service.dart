import 'dart:convert';

import 'package:easy_manage/utils/constants.dart';
import 'package:http/http.dart' as http;
class CurrencyApiService {

  static Future<dynamic> fetchCurrencyMoneyData() async {
    final url = Uri.parse('https://api.collectapi.com/economy/currencyToAll?int=10&base=USD');
    final headers = {
      'authorization': Constants.CURRENCY_API_KEY,
      'content-type': 'application/json',
    };

    try {
      final response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        // Başarılı yanıt alındı
        final data = json.decode(response.body);
        print(data); // Veriyi işleyebilirsiniz
        return data;
      } else {
        print('Hata: ${response.statusCode}');
        return {};
      }
    } catch (e) {
      print('İstek hatası: $e');
    }
  }

  static Future<dynamic> fetchCurrencyGoldData() async {
    final url = Uri.parse('https://api.collectapi.com/economy/goldPrice');
    final headers = {
      'authorization': Constants.CURRENCY_API_KEY,
      'content-type': 'application/json',
    };

    try {
      final response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        // Başarılı yanıt alındı
        final data = json.decode(response.body);

        print(data); // Veriyi işleyebilirsiniz
        return data;
      } else {
        print('Hata: ${response.statusCode}');
        return {};
      }
    } catch (e) {
      print('İstek hatası: $e');
      return {};
    }
  }

}