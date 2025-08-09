import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:easy_manage/screens/main_page_screen.dart';
import 'package:easy_manage/screens/questions_page.dart';
import 'package:easy_manage/services/supabase_service.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';

import '../providers/user_data_proider.dart';
import '../utils/app_color.dart';
import '../utils/constants.dart';
import '../utils/utils.dart';
import '../models/user_model.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

// Animasyon için kontrol
  List<bool> _isVisible = [false, false, false];

  Future<void> _sign() async {
    if (_formKey.currentState?.validate() ?? false) {
      bool result = await SupabaseService.loginUser(
          _emailController.text, _passwordController.text);

      if (result != null || result) {
        Utils.showPopUp(
            context, "Giriş Başarılı!", "Hoşgeldiniz!", ContentType.success);

        var data = await SupabaseService.fetchUserData();


        if (data['extra_data'] == null) {

          Navigator.push(
              context,
              PageTransition(
                type: PageTransitionType.scale,
                // Animasyon türü
                child: QuestionsPage(),
                alignment: Alignment.topCenter,
                duration: const Duration(milliseconds: 700),
                // Animasyon süresi
                reverseDuration:
                    const Duration(milliseconds: 600), // Geri dönüş süresi
              ));
        }else{
          Provider.of<UserProfileProvider>(context, listen: false).setSalary(int.parse(data['extra_data']['salary']));
          Provider.of<UserProfileProvider>(context, listen: false).setJob(data['extra_data']['job']);
          Navigator.pushReplacement(
              context,
              PageTransition(
                type: PageTransitionType.scale,
                // Animasyon türü
                child: MainPageScreen(),
                alignment: Alignment.topCenter,
                duration: const Duration(milliseconds: 700),
                // Animasyon süresi
                reverseDuration:
                const Duration(milliseconds: 600), // Geri dönüş süresi
              ));
        }
      } else {
        Utils.showPopUp(context, "Giriş Başarısız!", "Tekrar Deneyiniz!",
            ContentType.failure);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _startAnimation();
  }

  void _startAnimation() async {
    for (int i = 0; i < _isVisible.length; i++) {
      await Future.delayed(const Duration(milliseconds: 300));
      setState(() {
        _isVisible[i] = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Giriş Sayfası"),
        toolbarHeight: Utils.getScreenHeight(context) / 10,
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
        child: SafeArea(
          child: Center(
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // Email TextField
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 1500),
                    opacity: _isVisible[0] ? 1.0 : 0.0,
                    curve: Curves.easeInOutCubic,
                    child: Padding(
                      padding: EdgeInsets.only(
                        top: MediaQuery.of(context).size.height / 4,
                      ),
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width / 5,
                        child: TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            labelText: 'E-posta',
                            hintText: 'E-posta adresinizi girin',
                            prefixIcon: Icon(Icons.email),
                            border: OutlineInputBorder(),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'E-posta adresi gereklidir';
                            }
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
                    duration: const Duration(milliseconds: 1500),
                    opacity: _isVisible[1] ? 1.0 : 0.0,
                    curve: Curves.easeInOutCubic,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 30),
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width / 5,
                        child: TextFormField(
                          controller: _passwordController,
                          obscureText: true,
                          decoration: const InputDecoration(
                            labelText: 'Şifre',
                            hintText: 'Şifrenizi girin',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.lock),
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

                  // Giriş Butonu
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 1400),
                    opacity: _isVisible[2] ? 1.0 : 0.0,
                    curve: Curves.easeInOutCubic,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 150),
                      child: ElevatedButton(
                        onPressed: () async {
                          await _sign();
                        },
                        child: const Text('Giriş Yap'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
