import 'dart:convert';
import 'package:easy_manage/utils/constants.dart';
import 'package:http/http.dart' as http;

class GeminiAiService {

  static Future<dynamic> fetchAIResponse(Map<String, dynamic> financialData) async {
    final url = Uri.parse('https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=${Constants.GEMINI_API_KEY}');
    final headers = {'Content-Type': 'application/json'};

    // Verileri prompt formatında hazırlıyoruz
    final prompt = '''
  Benim aylık gelir ve giderlerim şu şekilde:
  Gelir: ${financialData['income']} TL
  Giderler:
  - Ev Kirası: ${financialData['rent']} TL
  - Yemek: ${financialData['food']} TL
  - Ulaşım: ${financialData['transport']} TL
  Ayırmak İstediğimiz Miktar ${financialData['birikim']} TL
 
    

  Bu verilere göre, bütçemi nasıl daha iyi yönetebilirim? Yardımcı olur musun?
  ''';

    final body = jsonEncode({
      'contents': [
        {
          'parts': [
            {'text': prompt}
          ]
        }
      ],
    });

    final response = await http.post(url, headers: headers, body: body);

    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      // Yanıtı uygun bir formata dönüştürüp döndürüyoruz
      var data = responseData['candidates'][0]['content']['parts'][0]['text'];
      print('AI Yanıtı: ${responseData['candidates']}');
      return data;
    } else {

      print('Hata: ${response.statusCode}');
      return [];
    }
  }
}



