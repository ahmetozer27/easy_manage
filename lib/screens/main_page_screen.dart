import 'dart:async';

import 'package:easy_manage/services/currency_api_service.dart';
import 'package:easy_manage/services/supabase_service.dart';
import 'package:easy_manage/utils/constants.dart';
import 'package:easy_manage/utils/utils.dart';
import 'package:easy_manage/widgets/infinite_quote_widget.dart';
import 'package:easy_manage/widgets/left_tab_widget.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import '../models/user_model.dart';
import '../providers/user_data_proider.dart';
import '../utils/app_color.dart';
import '../widgets/background_custom_paint_widget.dart';
import '../widgets/badge_widget.dart';
import 'dart:math';

class MainPageScreen extends StatefulWidget {
  const MainPageScreen({super.key});

  @override
  State<MainPageScreen> createState() => _MainPageScreenState();
}

class _MainPageScreenState extends State<MainPageScreen> {
  int touchedIndex = 0;
  double spor = 1;
  double hospital = 5;
  double shopping = 10;
  double music = 1;
  double travel = 10;
  double education = 1;
  double entertainment = 1;
  double care = 1;
  double diger = 1;
  double bill = 5;
  double rent = 1;


  int salary = 0;


  void calculateExpense(List interests) {

    for (int i = 0; i < interests.length; i++) {
      if (interests[i] == "Spor") {
        spor = 4;
      } else if (interests[i] == "Eğlence") {
        entertainment = 10;
      } else if (interests[i] == "Alışveriş") {
        shopping += 20;
        diger -= 10;
      } else if (interests[i] == "Müzik") {
        music = 4;
      } else if (interests[i] == "Bakım") {
        care = 10;
      } else if (interests[i] == "Seyahat") {
        travel += 10;
      } else if (interests[i] == "Eğitim") {
        education = 10;
      } else if (interests[i] == "Sağlık") {
        hospital += 5;
      }
    }

    diger = 100 -
        (spor +
            entertainment +
            shopping +
            music +
            care +
            travel +
            education +
            hospital +
            bill +
            rent);
  }

  @override
  void initState() {

    CurrencyApiService.fetchCurrencyMoneyData();
    CurrencyApiService.fetchCurrencyGoldData();
    // TODO: implement initState
    super.initState();
  }

  @override
  void didChangeDependencies() async {
    // TODO: implement didChangeDependencies
    // veriyi güncelle
    var data = await SupabaseService.fetchUserData();

    if (data['extra_data'] != null) {
      calculateExpense(data['extra_data']['interests']);
      salary = int.parse(data['extra_data']['salary']);
      rent = 100 *
          (double.parse(data['extra_data']['rent'])) /
          salary;
      int a = Constants.ortalamaFaturalar['${data['city']}']!;

      bill += (500 * a / salary);

      setState(() {});
    }
    super.didChangeDependencies();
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
                child: Row(
                  children: [
                    Text(
                      'Easy Manage',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Icon(Icons.home),
                  ],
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
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.logout),
                ),
              ),
            ],
          )
        ],
      ),
      // Drawer (Sol Menüyü ekleyelim)
      drawer: LeftTabWidget(),
      body: CustomPaint(
        painter: FinanceBackgroundPainter(),
        child: Stack(
          children: [
            Positioned(
                top: Utils.getScreenHeight(context) * 0.1,
                left: Utils.getScreenWidth(context) * 0.77,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: Utils.getScreenWidth(context) / 40,  // Kutu boyutu
                          height: Utils.getScreenWidth(context) / 40, // Kutu boyutu
                          child: Image.asset("lib/assets/images/bill.jpg",fit: BoxFit.fill,),
                          decoration: BoxDecoration(
                            color: Colors.white,  // Kutu içinin rengi
                            border: Border.all(
                              color: Colors.yellow,  // Kenar rengi
                              width: 1.0,  // Kenar kalınlığı
                            ),
                          ),
                        ),
                        SizedBox(width: Utils.getScreenWidth(context) / 60,),
                        Text("FATURA",style: TextStyle(fontSize: 20),),
                      ],
                    ),
                    SizedBox(
                      height: Utils.getScreenHeight(context)/50,
                    ),
                    Row(
                      children: [
                        Container(
                          width: Utils.getScreenWidth(context) / 40,  // Kutu boyutu
                          height: Utils.getScreenWidth(context) / 40, // Kutu boyutu
                          child: Image.asset("lib/assets/images/diger.png",fit: BoxFit.fill,),
                          decoration: BoxDecoration(
                            color: Colors.white,  // Kutu içinin rengi
                            border: Border.all(
                              color: Colors.yellow,  // Kenar rengi
                              width: 1.0,  // Kenar kalınlığı
                            ),
                          ),
                        ),
                        SizedBox(width: Utils.getScreenWidth(context) / 60,),
                        Text("KALAN",style: TextStyle(fontSize: 20),),
                      ],
                    ),
                    SizedBox(
                      height: Utils.getScreenHeight(context)/50,
                    ),
                    Row(
                      children: [
                        Container(
                          width: Utils.getScreenWidth(context) / 40,  // Kutu boyutu
                          height: Utils.getScreenWidth(context) / 40, // Kutu boyutu
                          child: Image.asset("lib/assets/images/entertainment.png",fit: BoxFit.fill,),
                          decoration: BoxDecoration(
                            color: Colors.white,  // Kutu içinin rengi
                            border: Border.all(
                              color: Colors.yellow,  // Kenar rengi
                              width: 1.0,  // Kenar kalınlığı
                            ),
                          ),
                        ),
                        SizedBox(width: Utils.getScreenWidth(context) / 60,),
                        Text("EĞLENCE",style: TextStyle(fontSize: 20),),
                      ],
                    ),
                    SizedBox(
                      height: Utils.getScreenHeight(context)/50,
                    ),
                    Row(
                      children: [
                        Container(
                          width: Utils.getScreenWidth(context) / 40,  // Kutu boyutu
                          height: Utils.getScreenWidth(context) / 40, // Kutu boyutu
                          child: Image.asset("lib/assets/images/fitness.png",fit: BoxFit.fill,),
                          decoration: BoxDecoration(
                            color: Colors.white,  // Kutu içinin rengi
                            border: Border.all(
                              color: Colors.yellow,  // Kenar rengi
                              width: 1.0,  // Kenar kalınlığı
                            ),
                          ),
                        ),
                        SizedBox(width: Utils.getScreenWidth(context) / 60,),
                        Text("SPOR",style: TextStyle(fontSize: 20),),
                      ],
                    ),
                    SizedBox(
                      height: Utils.getScreenHeight(context)/50,
                    ),
                    Row(
                      children: [
                        Container(
                          width: Utils.getScreenWidth(context) / 40,  // Kutu boyutu
                          height: Utils.getScreenWidth(context) / 40, // Kutu boyutu
                          child: Image.asset("lib/assets/images/hospital.png",fit: BoxFit.fill,),
                          decoration: BoxDecoration(
                            color: Colors.white,  // Kutu içinin rengi
                            border: Border.all(
                              color: Colors.yellow,  // Kenar rengi
                              width: 1.0,  // Kenar kalınlığı
                            ),
                          ),
                        ),
                        SizedBox(width: Utils.getScreenWidth(context) / 60,),
                        Text("SAĞLIK",style: TextStyle(fontSize: 20),),
                      ],
                    ),
                    SizedBox(
                      height: Utils.getScreenHeight(context)/50,
                    ),
                    Row(
                      children: [
                        Container(
                          width: Utils.getScreenWidth(context) / 40,  // Kutu boyutu
                          height: Utils.getScreenWidth(context) / 40, // Kutu boyutu
                          child: Image.asset("lib/assets/images/librarian.png",fit: BoxFit.fill,),
                          decoration: BoxDecoration(
                            color: Colors.white,  // Kutu içinin rengi
                            border: Border.all(
                              color: Colors.yellow,  // Kenar rengi
                              width: 1.0,  // Kenar kalınlığı
                            ),
                          ),
                        ),
                        SizedBox(width: Utils.getScreenWidth(context) / 60,),
                        Text("EĞİTİM",style: TextStyle(fontSize: 20),),
                      ],
                    ),
                    SizedBox(
                      height: Utils.getScreenHeight(context)/50,
                    ),
                    Row(
                      children: [
                        Container(
                          width: Utils.getScreenWidth(context) / 40,  // Kutu boyutu
                          height: Utils.getScreenWidth(context) / 40, // Kutu boyutu
                          child: Image.asset("lib/assets/images/Music.png",fit: BoxFit.fill,),
                          decoration: BoxDecoration(
                            color: Colors.white,  // Kutu içinin rengi
                            border: Border.all(
                              color: Colors.yellow,  // Kenar rengi
                              width: 1.0,  // Kenar kalınlığı
                            ),
                          ),
                        ),
                        SizedBox(width: Utils.getScreenWidth(context) / 60,),
                        Text("MÜZİK",style: TextStyle(fontSize: 20),),
                      ],
                    ),
                    SizedBox(
                      height: Utils.getScreenHeight(context)/50,
                    ),
                    Row(
                      children: [
                        Container(
                          width: Utils.getScreenWidth(context) / 40,  // Kutu boyutu
                          height: Utils.getScreenWidth(context) / 40, // Kutu boyutu
                          child: Image.asset("lib/assets/images/Shopping.png",fit: BoxFit.fill,),
                          decoration: BoxDecoration(
                            color: Colors.white,  // Kutu içinin rengi
                            border: Border.all(
                              color: Colors.yellow,  // Kenar rengi
                              width: 1.0,  // Kenar kalınlığı
                            ),
                          ),
                        ),
                        SizedBox(width: Utils.getScreenWidth(context) / 60,),
                        Text("ALIŞVERİŞ",style: TextStyle(fontSize: 20),),
                      ],
                    ),
                    SizedBox(
                      height: Utils.getScreenHeight(context)/50,
                    ),
                    Row(
                      children: [
                        Container(
                          width: Utils.getScreenWidth(context) / 40,  // Kutu boyutu
                          height: Utils.getScreenWidth(context) / 40, // Kutu boyutu
                          child: Image.asset("lib/assets/images/travel.png",fit: BoxFit.fill,),
                          decoration: BoxDecoration(
                            color: Colors.white,  // Kutu içinin rengi
                            border: Border.all(
                              color: Colors.yellow,  // Kenar rengi
                              width: 1.0,  // Kenar kalınlığı
                            ),
                          ),
                        ),
                        SizedBox(width: Utils.getScreenWidth(context) / 60,),
                        Text("ULAŞIM",style: TextStyle(fontSize: 20),),
                      ],
                    ),
                    SizedBox(
                      height: Utils.getScreenHeight(context)/50,
                    ),
                    Row(
                      children: [
                        Container(
                          width: Utils.getScreenWidth(context) / 40,  // Kutu boyutu
                          height: Utils.getScreenWidth(context) / 40, // Kutu boyutu
                          child: Image.asset("lib/assets/images/PersonalCare.png",fit: BoxFit.fill,),
                          decoration: BoxDecoration(
                            color: Colors.white,  // Kutu içinin rengi
                            border: Border.all(
                              color: Colors.yellow,  // Kenar rengi
                              width: 1.0,  // Kenar kalınlığı
                            ),
                          ),
                        ),
                        SizedBox(width: Utils.getScreenWidth(context) / 60,),
                        Text("KİŞİSEL BAKIM",style: TextStyle(fontSize: 20),),
                      ],
                    ),
                  ],
                )),
            Center(
              child: PieChart(
                PieChartData(
                  pieTouchData: PieTouchData(
                    touchCallback: (FlTouchEvent event, pieTouchResponse) {
                      setState(() {
                        if (!event.isInterestedForInteractions ||
                            pieTouchResponse == null ||
                            pieTouchResponse.touchedSection == null) {
                          touchedIndex = -1;
                          return;
                        }
                        touchedIndex =
                            pieTouchResponse.touchedSection!.touchedSectionIndex;
                      });
                    },
                  ),
                  borderData: FlBorderData(
                    show: false,
                  ),
                  sectionsSpace: 5,
                  centerSpaceRadius: 70,
                  sections: showingSections(spor, hospital, shopping, music, travel,
                      education, entertainment, care, diger),
                ),
              ),
            ),
            InfiniteQuoteWidget(),
            Padding(
              padding: EdgeInsets.only(bottom: Utils.getScreenHeight(context) * 0.7),
              child: Center(
                child: Text("TÜM GELİR GİDERLER",style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold
                ),),
              ),
            ),
        
          ],
        ),
      ),
    );
  }

  List<PieChartSectionData> showingSections(
      double spor,
      double hospital,
      double shopping,
      double music,
      double travel,
      double education,
      double entertainment,
      double care,
      double diger) {
    return List.generate(11, (i) {
      final isTouched = i == touchedIndex;
      final fontSize = isTouched ? 20.0 : 16.0;
      final radius = isTouched ? 140.0 : 100.0;
      final widgetSize = isTouched ? 55.0 : 40.0;
      const shadows = [Shadow(color: Colors.black, blurRadius: 2)];

      switch (i) {
        case 0:
          return PieChartSectionData(
            color: AppColor.ExpenseGraphColorGreen,
            value: spor,
            title: '${spor.toStringAsFixed(2)}%',
            radius: radius,
            titleStyle: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: const Color(0xffffffff),
              shadows: shadows,
            ),
            badgeWidget: BadgeWidget(
              'lib/assets/images/fitness.png',
              size: widgetSize,
              borderColor: Colors.yellow,
            ),
            badgePositionPercentageOffset: .98,
          );
        case 1:
          return PieChartSectionData(
            color: AppColor.ExpenseGraphColorBlue,
            value: hospital,
            title: '${hospital.toStringAsFixed(2)}%',
            radius: radius,
            titleStyle: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: const Color(0xffffffff),
              shadows: shadows,
            ),
            badgeWidget: BadgeWidget(
              'lib/assets/images/hospital.png',
              size: widgetSize,
              borderColor: Colors.black,
            ),
            badgePositionPercentageOffset: .98,
          );
        case 2:
          return PieChartSectionData(
            color: AppColor.ExpenseGraphColorBrown,
            value: education,
            title: '${education.toStringAsFixed(2)}%',
            radius: radius,
            titleStyle: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: const Color(0xffffffff),
              shadows: shadows,
            ),
            badgeWidget: BadgeWidget(
              'lib/assets/images/librarian.png',
              size: widgetSize,
              borderColor: Colors.black,
            ),
            badgePositionPercentageOffset: .98,
          );
        case 3:
          return PieChartSectionData(
            color: AppColor.ExpenseGraphColorPurple,
            value: music,
            title: '${music.toStringAsFixed(2)}%',
            radius: radius,
            titleStyle: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: const Color(0xffffffff),
              shadows: shadows,
            ),
            badgeWidget: BadgeWidget(
              'lib/assets/images/Music.png',
              size: widgetSize,
              borderColor: Colors.black,
            ),
            badgePositionPercentageOffset: .98,
          );
        case 4:
          return PieChartSectionData(
            color: AppColor.ExpenseGraphColorRed,
            value: care,
            title: '${care.toStringAsFixed(2)}%',
            radius: radius,
            titleStyle: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: const Color(0xffffffff),
              shadows: shadows,
            ),
            badgeWidget: BadgeWidget(
              'lib/assets/images/PersonalCare.png',
              size: widgetSize,
              borderColor: Colors.black,
            ),
            badgePositionPercentageOffset: .98,
          );
        case 5:
          return PieChartSectionData(
            color: AppColor.ExpenseGraphColorYellow,
            value: shopping,
            title: '${shopping.toStringAsFixed(2)}%',
            radius: radius,
            titleStyle: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: const Color(0xffffffff),
              shadows: shadows,
            ),
            badgeWidget: BadgeWidget(
              'lib/assets/images/Shopping.png',
              size: widgetSize,
              borderColor: Colors.black,
            ),
            badgePositionPercentageOffset: .98,
          );
        case 6:
          return PieChartSectionData(
            color: AppColor.ExpenseGraphColorBlack,
            value: travel,
            title: '${travel.toStringAsFixed(2)}%',
            radius: radius,
            titleStyle: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: const Color(0xffffffff),
              shadows: shadows,
            ),
            badgeWidget: BadgeWidget(
              'lib/assets/images/travel.png',
              size: widgetSize,
              borderColor: Colors.black,
            ),
            badgePositionPercentageOffset: .98,
          );
        case 7:
          return PieChartSectionData(
            color: AppColor.ExpenseGraphColorOrange,
            value: entertainment,
            title: '${entertainment.toStringAsFixed(2)}%',
            radius: radius,
            titleStyle: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: const Color(0xffffffff),
              shadows: shadows,
            ),
            badgeWidget: BadgeWidget(
              'lib/assets/images/entertainment.png',
              size: widgetSize,
              borderColor: Colors.black,
            ),
            badgePositionPercentageOffset: .98,
          );
        case 8:
          return PieChartSectionData(
            color: AppColor.ExpenseGraphColorGrey,
            value: diger,
            title: '${diger.toStringAsFixed(2)}%',
            radius: radius,
            titleStyle: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: const Color(0xffffffff),
              shadows: shadows,
            ),
            badgeWidget: BadgeWidget(
              'lib/assets/images/diger.png',
              size: widgetSize,
              borderColor: Colors.black,
            ),
            badgePositionPercentageOffset: .98,
          );
        case 9:
          return PieChartSectionData(
            color: AppColor.ExpenseGraphColorBlueAscent,
            value: rent,
            title: '${rent.toStringAsFixed(2)}%',
            radius: radius,
            titleStyle: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: const Color(0xffffffff),
              shadows: shadows,
            ),
            badgeWidget: BadgeWidget(
              'lib/assets/images/home.png',
              size: widgetSize,
              borderColor: Colors.black,
            ),
            badgePositionPercentageOffset: .98,
          );
        case 10:
          return PieChartSectionData(
            color: AppColor.ExpenseGraphColorBlueAscent,
            value: bill,
            title: '${bill.toStringAsFixed(2)}%',
            radius: radius,
            titleStyle: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: const Color(0xffffffff),
              shadows: shadows,
            ),
            badgeWidget: BadgeWidget(
              'lib/assets/images/bill.jpg',
              size: widgetSize,
              borderColor: Colors.black,
            ),
            badgePositionPercentageOffset: .98,
          );
        default:
          throw Exception('Oh no');
      }
    });
  }
}



