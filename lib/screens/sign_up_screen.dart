import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:easy_manage/services/supabase_service.dart';
import 'package:easy_manage/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../utils/app_color.dart';
import '../utils/constants.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _surnameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  // Başlangıçta seçili ülke ve şehir ve cinsiyet
  String _gender = 'Erkek';
  String? selectedCountry = 'Türkiye';
  String? selectedCity;

  // Görünürlük durumları için bir liste
  List<bool> visibilityStates = List.generate(8, (index) => false);

  // Kayıt ol butonuna tıklandığında yapılacak işlemler
  void _register() async {
    if (_formKey.currentState?.validate() ?? false) {
      var result = await SupabaseService.registerUser(
          _emailController.text,
          _passwordController.text,
          _nameController.text,
          _surnameController.text,
          _gender,
          selectedCountry!,
          selectedCity!);

      if (result is bool) {

        Utils.showPopUp(context, 'Kayıt Oluşturuldu!', "Aramıza Hoş Geldiniz.", ContentType.success);

        return;
      }

      if (result is AuthException) {
        if (result.message == "User already registered") {

          Utils.showPopUp(context, 'Hesabınız Mevcut!', "Hata!", ContentType.warning);

        }
      } else {
        Utils.showPopUp(context, 'Kayıt Oluşturulamadı!', "Hata!", ContentType.failure,);
      }
    }
  }

  @override
  void initState() {
    // Başlangıçta Türkiye seçili olduğunda ilk şehri seçmek
    selectedCity = Constants.countriesAndCities
        .firstWhere((country) => country.containsKey(selectedCountry))
        .values
        .first
        .first;

    // Yavaş sırayla açılma animasyonu
    for (int i = 0; i < visibilityStates.length; i++) {
      Future.delayed(Duration(milliseconds: i * 300), () {
        setState(() {
          visibilityStates[i] = true;
        });
      });
    }
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // Ülkeler listesi
    List<String> countries = Constants.countriesAndCities
        .map((country) => country.keys.first)
        .toList();

    // Seçili ülkenin şehirler listesi
    List<String> cities = Constants.countriesAndCities
        .firstWhere((country) => country.containsKey(selectedCountry))
        .values
        .first;

    return Scaffold(
        appBar: AppBar(
          toolbarHeight: Utils.getScreenHeight(context) / 10,
          title: const Text("Kayıt Olma Sayfası"),
          centerTitle: true,
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColor.AppBarColor1,
                  AppColor.AppBarColor2,
                  AppColor.AppBarColor3
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Ad
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 2500),
                    opacity: visibilityStates[0] ? 1.0 : 0.0,
                    curve: Curves.easeInOutCubic,
                    child: Padding(
                      padding: EdgeInsets.only(
                          top: Utils.getScreenHeight(context) / 10),
                      child: SizedBox(
                        width: Utils.getScreenWidth(context) / 5,
                        child: TextFormField(
                          controller: _nameController,
                          decoration: const InputDecoration(
                            labelText: 'Ad',
                            prefixIcon: Icon(Icons.person), // İkon eklendi
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'İsim gereklidir';
                            }
                            if (value.length < 2) {
                              return 'İsim en az 2 karakter olmalıdır';
                            }
                            return null;
                          },
                        ),
                      ),
                    ),
                  ),
                  // Soyad
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 3500),
                    opacity: visibilityStates[0] ? 1.0 : 0.0,
                    curve: Curves.easeInOutCubic,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 30),
                      child: SizedBox(
                        width: Utils.getScreenWidth(context) / 5,
                        child: TextFormField(
                          controller: _surnameController,
                          decoration: const InputDecoration(
                            labelText: 'Soyad',
                            prefixIcon:
                                Icon(Icons.person_outline), // İkon eklendi
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Soyisim gereklidir';
                            }
                            if (value.length < 2) {
                              return 'Soyisim en az 2 karakter olmalıdır';
                            }
                            return null;
                          },
                        ),
                      ),
                    ),
                  ),

                  // Email TextField
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 4500),
                    opacity: visibilityStates[0] ? 1.0 : 0.0,
                    curve: Curves.easeInOutCubic,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 30),
                      child: SizedBox(
                        width: Utils.getScreenWidth(context) / 5,
                        child: TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            labelText: 'E-posta',
                            hintText: 'E-posta adresinizi girin',
                            prefixIcon: Icon(Icons.email), // İkon eklendi
                            border: OutlineInputBorder(),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'E-posta adresi gereklidir';
                            }
                            // Basit email doğrulama
                            if (!RegExp(
                                    r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$")
                                .hasMatch(value)) {
                              return 'Geçersiz e-posta adresi';
                            }
                            return null;
                          },
                        ),
                      ),
                    ),
                  ),

                  // Şifre TextField
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 5000),
                    opacity: visibilityStates[0] ? 1.0 : 0.0,
                    curve: Curves.easeInOutCubic,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 30),
                      child: SizedBox(
                        width: Utils.getScreenWidth(context) / 5,
                        child: TextFormField(
                          controller: _passwordController,
                          obscureText: true,
                          decoration: const InputDecoration(
                            labelText: 'Şifre',
                            hintText: 'Şifrenizi girin',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.lock), // İkon eklendi
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Şifre gereklidir';
                            }
                            if (value.length < 6) {
                              return 'Şifre en az 6 karakter olmalıdır';
                            }
                            return null;
                          },
                        ),
                      ),
                    ),
                  ),

                  // Cinsiyet Seçimi
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 5500),
                    opacity: visibilityStates[0] ? 1.0 : 0.0,
                    curve: Curves.easeInOutCubic,
                    child: const Padding(
                      padding: EdgeInsets.only(top: 30, bottom: 20),
                      child: Text('Cinsiyet'),
                    ),
                  ),
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 6000),
                    opacity: visibilityStates[0] ? 1.0 : 0.0,
                    curve: Curves.easeInOutCubic,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 7,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Radio<String>(
                                value: 'Erkek',
                                groupValue: _gender,
                                onChanged: (value) {
                                  setState(() {
                                    _gender = value!;
                                  });
                                },
                              ),
                              const Text(
                                'Erkek',
                                style: TextStyle(fontSize: 18),
                              ),
                              const Padding(
                                padding: EdgeInsets.only(left: 5),
                                child: Icon(
                                  FontAwesomeIcons.mars,
                                  color: Colors.blueAccent,
                                ),
                              )
                            ],
                          ),
                        ),
                        const Spacer(
                          flex: 1,
                        ),
                        Expanded(
                          flex: 7,
                          child: Row(
                            children: [
                              Radio<String>(
                                value: 'Kadın',
                                groupValue: _gender,
                                onChanged: (value) {
                                  setState(() {
                                    _gender = value!;
                                  });
                                },
                              ),
                              const Text(
                                'Kadın',
                                style: TextStyle(fontSize: 18),
                              ),
                              const Padding(
                                padding: EdgeInsets.only(left: 5),
                                child: Icon(
                                  FontAwesomeIcons.venus,
                                  color: Colors.pinkAccent,
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Ülke Şehir Seçimi
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 6500),
                    opacity: visibilityStates[0] ? 1.0 : 0.0,
                    curve: Curves.easeInOutCubic,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 30),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 14,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Column(
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.only(bottom: 20),
                                      child: Text('Ülke'),
                                    ),
                                    // Ülke seçimi
                                    DropdownButton<String>(
                                      value: selectedCountry,
                                      onChanged: (newCountry) {
                                        setState(() {
                                          selectedCountry = newCountry;
                                          // Yeni ülke seçildiğinde ilk şehri seç
                                          selectedCity = Constants
                                              .countriesAndCities
                                              .firstWhere((country) => country
                                                  .containsKey(selectedCountry))
                                              .values
                                              .first
                                              .first;
                                        });
                                      },
                                      items: countries.map((country) {
                                        return DropdownMenuItem<String>(
                                          value: country,
                                          child: SizedBox(
                                              width:
                                                  Utils.getScreenWidth(context) /
                                                      13,
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                    left: 5),
                                                child: Text(country),
                                              )),
                                        );
                                      }).toList(),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Spacer(
                            flex: 1,
                          ),
                          Expanded(
                            flex: 14,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.only(bottom: 20),
                                      child: Text('Şehir'),
                                    ),
                                    // Şehir dropdown
                                    DropdownButton<String>(
                                      value: selectedCity,
                                      onChanged: (newCity) {
                                        setState(() {
                                          selectedCity = newCity;
                                        });
                                      },
                                      items: cities.map((city) {
                                        return DropdownMenuItem<String>(
                                          value: city,
                                          child: SizedBox(
                                              width:
                                                  Utils.getScreenWidth(context) /
                                                      13,
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                    left: 5),
                                                child: Text(city),
                                              )),
                                        );
                                      }).toList(),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Kayıt Ol Butonu
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 7000),
                    opacity: visibilityStates[0] ? 1.0 : 0.0,
                    curve: Curves.easeInOutCubic,
                    child: Padding(
                      padding: EdgeInsets.only(top: Utils.getScreenHeight(context) /12),
                      child: ElevatedButton(
                        onPressed: _register,
                        child: const Text('Kayıt Ol'),
                      ),
                    ),
                  ),
                ],
              )),
        ));
  }
}
