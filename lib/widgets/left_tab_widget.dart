import 'package:easy_manage/screens/charts_screen.dart';
import 'package:easy_manage/screens/currant_rates_screen.dart';
import 'package:easy_manage/screens/gemini_ai_screen.dart';
import 'package:easy_manage/screens/investment_screen.dart';
import 'package:easy_manage/screens/main_page_screen.dart';
import 'package:easy_manage/screens/plans_page.dart';
import 'package:easy_manage/screens/profile_screen.dart';
import 'package:easy_manage/screens/works_manager_screen.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:page_transition/page_transition.dart';

class LeftTabWidget extends StatelessWidget {
  const LeftTabWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Text(
              'Easy Manage',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            title: Row(
              children: [
                Icon(Icons.home),
                Padding(
                  padding: const EdgeInsets.only(left: 5),
                  child: const Text('Anasayfa'),
                ),

              ],
            ),
            onTap: () {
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
            },
          ),
          ListTile(
            title: Row(
              children: [
                Icon(Icons.trending_up),
                Padding(
                  padding: const EdgeInsets.only(left: 5),
                  child: const Text('Yatırım'),
                ),
              ],
            ),
            onTap: () {
              Navigator.pushReplacement(
                  context,
                  PageTransition(
                    type: PageTransitionType.scale,
                    // Animasyon türü
                    child: InvestmentScreen(),
                    alignment: Alignment.topCenter,
                    duration: const Duration(milliseconds: 700),
                    // Animasyon süresi
                    reverseDuration:
                    const Duration(milliseconds: 600), // Geri dönüş süresi
                  ));
            },
          ),
          ListTile(
            title: Row(
              children: [
                Icon(Icons.business_center),
                Padding(
                  padding: const EdgeInsets.only(left: 5),
                  child: const Text('İş Yönetimi'),
                ),
              ],
            ),
            onTap: () {
              Navigator.pushReplacement(
                  context,
                  PageTransition(
                    type: PageTransitionType.scale,
                    // Animasyon türü
                    child: WorksManagerScreen(),
                    alignment: Alignment.topCenter,
                    duration: const Duration(milliseconds: 700),
                    // Animasyon süresi
                    reverseDuration:
                    const Duration(milliseconds: 600), // Geri dönüş süresi
                  ));

            },
          ),
          ListTile(
            title: Row(
              children: [
                Icon(Icons.event_note),
                Padding(
                  padding: const EdgeInsets.only(left: 5),
                  child: const Text('Planlar'),
                ),
              ],
            ),
            onTap: () {
              Navigator.pushReplacement(
                  context,
                  PageTransition(
                    type: PageTransitionType.scale,
                    // Animasyon türü
                    child: PlansPage(),
                    alignment: Alignment.topCenter,
                    duration: const Duration(milliseconds: 700),
                    // Animasyon süresi
                    reverseDuration:
                    const Duration(milliseconds: 600), // Geri dönüş süresi
                  ));
            },
          ),
          ListTile(
            title: Row(
              children: [
                Icon(Icons.table_chart),
                Padding(
                  padding: const EdgeInsets.only(left: 5),
                  child: const Text('Çizelgeler'),
                ),
              ],
            ),
            onTap: () {
              Navigator.pushReplacement(
                  context,
                  PageTransition(
                    type: PageTransitionType.scale,
                    // Animasyon türü
                    child: ChartsScreen(),
                    alignment: Alignment.topCenter,
                    duration: const Duration(milliseconds: 700),
                    // Animasyon süresi
                    reverseDuration:
                    const Duration(milliseconds: 600), // Geri dönüş süresi
                  ));
            },
          ),
          ListTile(
            title: Row(
              children: [
                Icon(FontAwesomeIcons.robot),
                Padding(
                  padding: const EdgeInsets.only(left: 5),
                  child: const Text('Yapay Zeka Önerisi'),
                ),
              ],
            ),
            onTap: () {
              Navigator.pushReplacement(
                  context,
                  PageTransition(
                    type: PageTransitionType.scale,
                    // Animasyon türü
                    child: GeminiAiScreen(),
                    alignment: Alignment.topCenter,
                    duration: const Duration(milliseconds: 700),
                    // Animasyon süresi
                    reverseDuration:
                    const Duration(milliseconds: 600), // Geri dönüş süresi
                  ));
            },
          ),
          ListTile(
            title: Row(
              children: [
                Icon(FontAwesomeIcons.dollar),
                Padding(
                  padding: const EdgeInsets.only(left: 5),
                  child: const Text('Güncel Döviz Kurları'),
                ),
              ],
            ),
            onTap: () {
              Navigator.pushReplacement(
                  context,
                  PageTransition(
                    type: PageTransitionType.scale,
                    // Animasyon türü
                    child: CurrencyPage(),
                    alignment: Alignment.topCenter,
                    duration: const Duration(milliseconds: 700),
                    // Animasyon süresi
                    reverseDuration:
                    const Duration(milliseconds: 600), // Geri dönüş süresi
                  ));
            },
          ),
          ListTile(
            title: Row(
              children: [
                Icon(Icons.account_circle),
                Padding(
                  padding: const EdgeInsets.only(left: 5),
                  child: const Text('Profil'),
                ),
              ],
            ),
            onTap: () {
              Navigator.pushReplacement(
                  context,
                  PageTransition(
                    type: PageTransitionType.scale,
                    // Animasyon türü
                    child: ProfileScreen(),
                    alignment: Alignment.topCenter,
                    duration: const Duration(milliseconds: 700),
                    // Animasyon süresi
                    reverseDuration:
                    const Duration(milliseconds: 600), // Geri dönüş süresi
                  ));
            },
          ),
        ],
      ),
    );
  }
}