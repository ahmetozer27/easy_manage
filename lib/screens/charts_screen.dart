import 'package:easy_manage/utils/constants.dart';
import 'package:easy_manage/utils/utils.dart';
import 'package:easy_manage/widgets/left_tab_widget.dart';
import 'package:easy_manage/widgets/modern_graph_widget.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/plans_provider.dart';
import '../utils/app_color.dart';
import '../widgets/background_custom_paint_widget.dart';

class ChartsScreen extends StatefulWidget {
  const ChartsScreen({super.key});

  @override
  State<ChartsScreen> createState() => _ChartsScreenState();
}

class _ChartsScreenState extends State<ChartsScreen> {
  int plan = 0;


  void getPlan() {
    plan = Provider.of<PlansProvider>(context, listen: false).plan_index ?? 0;
    setState(() {});
  }

  List<BarChartGroupData>? getBarSize() {
    switch (plan) {
      case 0:
        return [
          BarChartGroupData(
              x: 0, barRods: [BarChartRodData(toY: 5, color: Colors.blue)]),
          BarChartGroupData(
              x: 1, barRods: [BarChartRodData(toY: 4, color: Colors.green)]),
          BarChartGroupData(
              x: 2, barRods: [BarChartRodData(toY: 1, color: Colors.red)]),
        ];

      case 1:
        return [
          BarChartGroupData(
              x: 0, barRods: [BarChartRodData(toY: 6, color: Colors.blue)]),
          BarChartGroupData(
              x: 1, barRods: [BarChartRodData(toY: 3, color: Colors.green)]),
          BarChartGroupData(
              x: 2, barRods: [BarChartRodData(toY: 1, color: Colors.red)]),
        ];

      case 2:
        return [
          BarChartGroupData(
              x: 0, barRods: [BarChartRodData(toY: 5, color: Colors.blue)]),
          BarChartGroupData(
              x: 1, barRods: [BarChartRodData(toY: 3, color: Colors.green)]),
          BarChartGroupData(
              x: 2, barRods: [BarChartRodData(toY: 2, color: Colors.red)]),
        ];

      case 3:
        return [
          BarChartGroupData(
              x: 0, barRods: [BarChartRodData(toY: 5, color: Colors.blue)]),
          BarChartGroupData(
              x: 1, barRods: [BarChartRodData(toY: 2, color: Colors.green)]),
          BarChartGroupData(
              x: 2, barRods: [BarChartRodData(toY: 3, color: Colors.red)]),
        ];

      default:
        break;
    }
  }

  @override
  void initState() {
    getPlan();
    // TODO: implement initState
    super.initState();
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
                    Icon(Icons.table_chart),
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
      body: CustomPaint(
        painter: FinanceBackgroundPainter(),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text("Aktif Planınız : "),
                    SizedBox(
                      width: Utils.getScreenWidth(context) * 0.8,
                      height: Utils.getScreenHeight(context) * 0.13,
                      child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            // Köşe yuvarlaması
                            gradient: LinearGradient(
                              colors: [
                                AppColor.AppBarColor1,
                                AppColor.AppBarColor2,
                                AppColor.AppBarColor3
                              ], // Gradyan renkleri
                              begin: Alignment.topLeft, // Gradyan başlangıcı
                              end: Alignment.bottomRight, // Gradyan sonu
                            ),
                          ),
                          child: Constants.options[plan]),
                    ),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.only(top: 50),
                  child: Row(children: [
                    Expanded(
                      child: Container(
                        color: Colors.blue[50],
                        child: Center(
                            child: Container(
                              height: Utils.getScreenHeight(context)*1.3,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  // Başlık
                                  Expanded(
                                      flex: 1,
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text("BEFORE",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
                                      Icon(Icons.undo,size: 30,),

                                    ],
                                  )),
                                  Divider(height: 5,color: Colors.grey,),
                                  // Tablolar
                                  Expanded(
                                    flex: 3,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        SizedBox(
                                          height: Utils.getScreenHeight(context) / 3,
                                          width: Utils.getScreenWidth(context) / 3,
                                          child: BarChart(
                                            BarChartData(
                                                alignment: BarChartAlignment.spaceAround,
                                                // Çubuklar arası boşluk
                                                maxY: 10,
                                                // Y ekseninin maksimum değeri
                                                barGroups: [
                                                  BarChartGroupData(
                                                      x: 0, barRods: [BarChartRodData(toY: 6, color: Colors.blue)]),
                                                  BarChartGroupData(
                                                      x: 1, barRods: [BarChartRodData(toY: 1, color: Colors.green)]),
                                                  BarChartGroupData(
                                                      x: 2, barRods: [BarChartRodData(toY: 3, color: Colors.red)]),
                                                ],
                                                borderData: FlBorderData(
                                                    show: true, border: Border.all(color: Colors.black)),
                                                titlesData: FlTitlesData(
                                                    bottomTitles: AxisTitles(
                                                        sideTitles: SideTitles(
                                                          showTitles: true,
                                                          getTitlesWidget: (value, meta) {
                                                            String title;
                                                            switch (value.toInt()) {
                                                              case 0:
                                                                title = 'İhtiyaç';
                                                                break;
                                                              case 1:
                                                                title = 'Yatırım';
                                                                break;
                                                              case 2:
                                                                title = 'Borç';
                                                                break;
                                                              default:
                                                                title = '';
                                                                break;
                                                            }
                                                            return Text(
                                                              title,
                                                              style: TextStyle(
                                                                fontSize: 14,
                                                                fontWeight: FontWeight.bold,
                                                                color: Colors.black,
                                                              ),
                                                            );
                                                          },
                                                        )))),
                                          ),
                                        ),
                                        // SizedBox(
                                        //     width: 400,
                                        //     height: 400,
                                        //     child: ModernGraphWidget())
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                      flex: 3,
                                      child: SizedBox(
                                          height: Utils.getScreenHeight(context) / 5,
                                          width: Utils.getScreenWidth(context) / 3,
                                          child: Column(
                                            children: [
                                              Text("Gelir",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
                                              ModernGraphWidget(showAvg: false),
                                            ],
                                          ))),
                                ],
                              ),
                            ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        color: Colors.green[50],
                        child: Center(
                          child: Container(
                            height: Utils.getScreenHeight(context)*1.3,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                // Başlık
                                Expanded(
                                    flex: 1,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text("AFTER",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
                                        Icon(Icons.redo,size: 30,),

                                      ],
                                    )),
                                Divider(height: 5,color: Colors.grey,),
                                // Tablolar
                                Expanded(
                                  flex: 3,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SizedBox(
                                        height: Utils.getScreenHeight(context) / 3,
                                        width: Utils.getScreenWidth(context) / 3,
                                        child: BarChart(
                                          BarChartData(
                                              alignment: BarChartAlignment.spaceAround,
                                              // Çubuklar arası boşluk
                                              maxY: 10,
                                              // Y ekseninin maksimum değeri
                                              barGroups: getBarSize(),
                                              borderData: FlBorderData(
                                                  show: true, border: Border.all(color: Colors.black)),
                                              titlesData: FlTitlesData(
                                                  bottomTitles: AxisTitles(
                                                      sideTitles: SideTitles(
                                                        showTitles: true,
                                                        getTitlesWidget: (value, meta) {
                                                          String title;
                                                          switch (value.toInt()) {
                                                            case 0:
                                                              title = 'İhtiyaç';
                                                              break;
                                                            case 1:
                                                              title = 'Yatırım';
                                                              break;
                                                            case 2:
                                                              title = 'Borç';
                                                              break;
                                                            default:
                                                              title = '';
                                                              break;
                                                          }
                                                          return Text(
                                                            title,
                                                            style: TextStyle(
                                                              fontSize: 14,
                                                              fontWeight: FontWeight.bold,
                                                              color: Colors.black,
                                                            ),
                                                          );
                                                        },
                                                      )))),
                                        ),
                                      ),
                                      // SizedBox(
                                      //     width: 400,
                                      //     height: 400,
                                      //     child: ModernGraphWidget())
                                    ],
                                  ),
                                ),
                                Expanded(
                                    flex: 3,
                                    child: SizedBox(
                                        height: Utils.getScreenHeight(context) / 5,
                                        width: Utils.getScreenWidth(context) / 3,
                                        child: Column(
                                          children: [
                                            Text("Gelir",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
                                            ModernGraphWidget(showAvg: true),
                                          ],
                                        ))),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],),
                ),

              ],
            ),
          ),
        ),
      ),
      drawer: LeftTabWidget(),
    );
  }
}
