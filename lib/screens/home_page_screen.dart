import 'dart:async';

import 'package:easy_manage/screens/login_screen.dart';
import 'package:easy_manage/screens/sign_up_screen.dart';
import 'package:easy_manage/utils/constants.dart';
import 'package:easy_manage/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

import '../utils/app_color.dart';

class HomePageScreen extends StatefulWidget {
  const HomePageScreen({super.key});

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen>
    with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Timer _autoPageTimer;

  final List<Map<String, String>> pages = [
    {
      "image": "lib/assets/images/Anasayfa.jpg",
      "text": "Hesap Yönetiminiz Bizden Sorulur!",
    },
    {
      "image": "lib/assets/images/Anasayfa Picture.jpg",
      "text": "Detaylı Grafikler Eşliğinde Yönetin",
    },
    {
      "image": "lib/assets/images/anasayfa test.webp",
      "text": "Üst Düzey Yatırım Tavsiyeleri",
    },
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500), // Animasyon süresi
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOutCubic,
    );

    // İlk animasyon
    _animationController.forward();

    // Otomatik geçiş başlat
    _startAutoTransition();
  }

  void _startAutoTransition() {
    _autoPageTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_currentIndex < pages.length - 1) {
        _currentIndex++;
      } else {
        _currentIndex = 0; // Döngü için başa dön
      }

      _pageController.animateToPage(
        _currentIndex,
        duration: const Duration(seconds: 2),
        curve: Curves.easeInOutCubic,
      );

      // Her geçişte animasyonu yeniden başlat
      _animationController.reset();
      _animationController.forward();
    });
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });

    // Animasyonu yeniden başlat
    _animationController.reset();
    _animationController.forward();
  }

  @override
  void dispose() {
    _autoPageTimer.cancel();
    _animationController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: Utils.getScreenHeight(context) / 10,
        title: Row(
          children: [
            SizedBox(
              width: Utils.getScreenWidth(context) / 10,
              height: Utils.getScreenHeight(context) / 10,
              child: Image.asset('lib/assets/images/logo.png'),
            ),
            Expanded(
              child: const Padding(
                padding: EdgeInsets.only(left: 5),
                child: Text(
                  'Easy Manage',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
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
        actions: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    PageTransition(
                      type: PageTransitionType.rightToLeft,
                      // Animasyon türü
                      child: const SignUpScreen(),
                      duration: const Duration(milliseconds: 700),
                      // Animasyon süresi
                      reverseDuration: const Duration(
                          milliseconds: 600), // Geri dönüş süresi
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.SignUpButtonColor),
                child: const Text("Kayıt Ol"),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      PageTransition(
                        type: PageTransitionType.rightToLeft,
                        // Animasyon türü
                        child: const LoginScreen(),
                        duration: const Duration(milliseconds: 700),
                        // Animasyon süresi
                        reverseDuration: const Duration(
                            milliseconds: 600), // Geri dönüş süresi
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.LoginButtonColor),
                  child: const Text("Giriş Yap"),
                ),
              ),
            ],
          )
        ],
      ),
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: _onPageChanged,
            itemCount: pages.length,
            itemBuilder: (context, index) {
              return Stack(
                fit: StackFit.expand,
                children: [
                  Opacity(
                    opacity: 0.85,
                    child: Image.asset(
                      pages[index]["image"]!,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: ShaderMask(
                        shaderCallback: (bounds) {
                          return const LinearGradient(
                            colors: [Colors.blue, Colors.purple, Colors.red],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ).createShader(
                              Rect.fromLTWH(0, 0, bounds.width, bounds.height));
                        },
                        blendMode: BlendMode.srcIn,
                        // Renklerin sadece metne uygulanmasını sağlar
                        child: Text(
                          pages[index]["text"]!,
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            shadows: [
                              Shadow(
                                blurRadius: 10.0,
                                color: Colors.black54,
                                offset: Offset(2.0, 2.0),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
          Positioned(
            left: 16,
            top: MediaQuery.of(context).size.height / 2 - 30,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
              onPressed: () {
                _autoPageTimer.cancel(); // Otomatik geçişi durdur
                if (_currentIndex > 0) {
                  _currentIndex--;
                } else {
                  _currentIndex = pages.length - 1;
                }
                _pageController.animateToPage(
                  _currentIndex,
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                );
                _animationController.reset();
                _animationController.forward();
                _startAutoTransition(); // Otomatik geçişi tekrar başlat
              },
            ),
          ),
          Positioned(
            right: 16,
            top: MediaQuery.of(context).size.height / 2 - 30,
            child: IconButton(
              icon: const Icon(Icons.arrow_forward,
                  color: Colors.white, size: 30),
              onPressed: () {
                _autoPageTimer.cancel(); // Otomatik geçişi durdur
                if (_currentIndex < pages.length - 1) {
                  _currentIndex++;
                } else {
                  _currentIndex = 0;
                }
                _pageController.animateToPage(
                  _currentIndex,
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                );
                _animationController.reset();
                _animationController.forward();
                _startAutoTransition(); // Otomatik geçişi tekrar başlat
              },
            ),
          ),

        ],
      ),
    );
  }
}
