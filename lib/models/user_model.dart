class UserProfile {
  String? job;
  int? rent;
  int? salary;
  int? persons;
  List<dynamic>? interests;
  int? destination;
  int? debt;

  UserProfile({
    required this.job,
    required this.rent,
    required this.salary,
    required this.persons,
    required this.interests,
    required this.destination,
    required this.debt,
  });

  // JSON'dan UserProfile nesnesine dönüştürme
  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      job: json['job'] ?? "job yok",
      rent: _parseInt(json['rent']),
      salary: _parseInt(json['salary']),
      persons: _parseInt(json['persons']),
      interests: _parseInterests(json['interests']),
      destination: _parseInt(json['destination']),
      debt: _parseInt(json['debt']),
    );
  }

  // UserProfile nesnesini JSON'a dönüştürme
  Map<String, dynamic> toJson() {
    return {
      'job': job,
      'rent': rent.toString(),
      'salary': salary.toString(),
      'persons': persons.toString(),
      'interests': interests,
      'destination': destination.toString(),
      'debt': debt.toString(),
    };
  }

  // Güvenli int dönüşümü
  static int? _parseInt(dynamic value) {
    if (value == null) return null;  // Eğer değer null ise null döndür
    if (value is int) return value;  // Eğer zaten int ise olduğu gibi döndür
    try {
      return int.parse(value.toString());  // Geçerli bir int dönüştürmesi
    } catch (e) {
      return -1;  // Hata durumunda varsayılan bir değer döndür
    }
  }

  // Güvenli List<String> dönüşümü
  static List<dynamic>? _parseInterests(dynamic value) {
    if (value == null) return [];  // Eğer değer null ise boş liste döndür
    if (value is List) {
      // List'i String tipine dönüştür
      return List<String>.from(value.map((item) => item.toString()));
    } else if (value is String) {
      // Eğer gelen veri tek bir stringse, onu bir listeye dönüştür
      return [value];
    }
    return [];  // Geçerli bir liste değilse boş liste döndür
  }

  // Aylık birikimi hesaplama
  int calculateSavings() {
    int expenses = rent! + debt!;
    return (salary! - expenses).clamp(0, salary!);
  }

  // Mali durum stabil mi kontrolü
  bool isFinanciallyStable() {
    return calculateSavings() > (salary! * 0.2).toInt();
  }
}
