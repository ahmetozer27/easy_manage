import 'package:easy_manage/services/decision_tree_service.dart';
import 'package:easy_manage/services/supabase_service.dart';
import 'package:easy_manage/utils/app_color.dart';
import 'package:easy_manage/utils/constants.dart';
import 'package:easy_manage/utils/utils.dart';
import 'package:easy_manage/widgets/background_custom_paint_widget.dart';
import 'package:easy_manage/widgets/left_tab_widget.dart';
import 'package:flutter/material.dart';

class InvestmentScreen extends StatefulWidget {
  const InvestmentScreen({super.key});

  @override
  State<InvestmentScreen> createState() => _InvestmentScreenState();
}

class _InvestmentScreenState extends State<InvestmentScreen> {
  final ScrollController _scrollController = ScrollController();
  String _selectedContent = "Bir kutuya tıklayın!";
  bool _visible = false;

  List<String> recommendations = [];
  void _scrollToBottom() {
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  void getRecommendations(String riskLevel) async{

    String debtLevel;
    String incomeLevel;
    double inflationRate;
    String inflation = "lowInflation";

    var data = await SupabaseService.fetchUserData();

    if(data != null) {
      int salary = int.parse(data['extra_data']['salary']);


      if(salary > 100000){
        incomeLevel = "highIncome";
      }else if(salary > 50000){
        incomeLevel = "mediumIncome";
      }else{
        incomeLevel = "lowIncome";
      }

      if(salary / double.parse((data['extra_data']['debt']))  > 3){
        debtLevel = "lowDebt";
      }else{
        debtLevel = "highDebt";
      }

      inflationRate = Constants.illerEnflasyonOranlari['${data['city']}']!;


      if (inflationRate >= 20) {
        inflation = "highInflation";
      } else if (inflationRate >= 10 && inflationRate < 20) {
        inflation = "mediumInflation";
      } else {
        inflation = "lowInflation";
      }

      recommendations = DecisionTreeService.getInvestmentAdvice(
          riskLevel, debtLevel, incomeLevel, inflation);
      setState(() {

      });
    }
  }


  @override
  void initState() {
    super.initState();
    // Animasyonu gecikmeli başlatmak için bir süre ekliyoruz
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _visible = true;
      });
    });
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
                    Icon(Icons.trending_up)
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
          controller: _scrollController,
          child: Column(
            children: [
              // Ana Ekran Kutuları
              SizedBox(
                height: MediaQuery.of(context).size.height,
                child: Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Container(
                        color: Colors.blue[50],
                        child: Center(
                          child: Padding(
                            padding: EdgeInsets.only(
                                left: Utils.getScreenWidth(context) / 15,
                                right: Utils.getScreenWidth(context) / 15,
                                bottom: Utils.getScreenHeight(context) / 5,
                                top: Utils.getScreenHeight(context) / 20),
                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  _selectedContent =
                                      "Uzun Vadeli Yatırım seçildi.";
                                  getRecommendations("lowRisk");
                                });
                                _scrollToBottom();
                              },
                              child: Container(
                                height: double.infinity,
                                width: double.infinity,
                                padding: const EdgeInsets.all(16.0),
                                decoration: BoxDecoration(
                                  color: Colors.blue,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  children: [
                                    const Text(
                                      'Uzun Vadeli Yatırım',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 25,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 20),
                                    Text(
                                      Constants.leftBlockContent,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Container(
                        color: Colors.green[50],
                        child: Center(
                          child: Padding(
                            padding: EdgeInsets.only(
                                left: Utils.getScreenWidth(context) / 15,
                                right: Utils.getScreenWidth(context) / 15,
                                bottom: Utils.getScreenHeight(context) / 5,
                                top: Utils.getScreenHeight(context) / 20),
                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  _selectedContent =
                                  "Kısa Vadeli Yatırım seçildi.";
                                  getRecommendations("highRisk");

                                });
                                _scrollToBottom();
                              },
                              child: Container(
                                height: double.infinity,
                                width: double.infinity,
                                padding: const EdgeInsets.all(16.0),
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  children: [
                                    const Text(
                                      'Kısa Vadeli Yatırım',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 25,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 20),
                                    Text(
                                      Constants.rightBlockContent,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Detay Kısmı
              Container(
                color: Colors.grey[200],
                width: double.infinity,
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_upward),
                      onPressed: _scrollToTop,
                    ),
                    const Text(
                      "Öneriler !",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: Utils.getScreenWidth(context) * 0.9,
                      height: Utils.getScreenHeight(context) * 0.3,
                      child: ListView.builder(
                        itemCount: recommendations.length,
                        itemBuilder: (context, index) {
                          return Container(
                            margin: EdgeInsets.symmetric(vertical: 8.0),
                            padding: EdgeInsets.all(12.0),
                            decoration: BoxDecoration(
                              color: Colors.blue.shade50,
                              borderRadius: BorderRadius.circular(12.0),
                              border: Border.all(
                                color: Colors.blue.shade200,
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.blue.shade100.withOpacity(0.5),
                                  blurRadius: 6.0,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.lightbulb, // Tavsiye için bir simge
                                  color: Colors.blue.shade600,
                                  size: 28.0,
                                ),
                                SizedBox(width: 12.0),
                                Expanded(
                                  child: Text(
                                    recommendations[index],
                                    style: TextStyle(
                                      fontSize: 16.0,
                                      color: Colors.blue.shade900,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      drawer: LeftTabWidget(),
    );
  }
}
