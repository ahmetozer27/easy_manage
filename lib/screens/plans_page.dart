import 'package:easy_manage/providers/plans_provider.dart';
import 'package:easy_manage/utils/utils.dart';
import 'package:easy_manage/widgets/left_tab_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../utils/app_color.dart';
import '../widgets/background_custom_paint_widget.dart';

class PlansPage extends StatefulWidget {
  const PlansPage({super.key});

  @override
  State<PlansPage> createState() => _PlansPageState();
}

class _PlansPageState extends State<PlansPage> {
  int? selectedOption = 0; // Seçilen seçenek

  List<Widget> options = [
    Row(
      children: [
        Spacer(
          flex: 1,
        ),
        Text(
          "5 - 4 - 1",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        Spacer(
          flex: 1,
        ),
        Icon(FontAwesomeIcons.arrowRightLong),
        Spacer(
          flex: 2,
        ),
        Text("Az Yatırım Yüksek Borş Ödeme"),
        Spacer(
          flex: 6,
        )
      ],
    ),
    Row(
      children: [
        Spacer(
          flex: 1,
        ),
        Text("6 - 3 - 1",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        Spacer(
          flex: 1,
        ),
        Icon(FontAwesomeIcons.arrowRightLong),
        Spacer(
          flex: 2,
        ),
        Text("Az Yatırım Yüksek Konfor"),
        Spacer(
          flex: 7,
        )
      ],
    ),
    Row(
      children: [
        Spacer(
          flex: 1,
        ),
        Text("5 - 3 - 2",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        Spacer(
          flex: 1,
        ),
        Icon(FontAwesomeIcons.arrowRightLong),
        Spacer(
          flex: 2,
        ),
        Text("Orta Yatırım Borç Ödeme"),
        Spacer(
          flex: 7,
        )
      ],
    ),
    Row(
      children: [
        Spacer(
          flex: 1,
        ),
        Text("5 - 2 - 3",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        Spacer(
          flex: 1,
        ),
        Icon(FontAwesomeIcons.arrowRightLong),
        Spacer(
          flex: 2,
        ),
        Text("Yüksek Yatırım Düşük Borç Ödeme"),
        Spacer(
          flex: 6,
        )
      ],
    ),
  ];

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
                    Icon(Icons.event_note),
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
        child: Consumer<PlansProvider>(
          builder: (context, provider, child) {
            selectedOption = provider.plan_index;
            return
            ListView(
              children: List.generate(4, (index) {
                return Padding(
                  padding: EdgeInsets.all(Utils.getScreenHeight(context) / 30),
                  child: Container(
                    height: Utils.getScreenHeight(context) / 7, // Yükseklik ayarı
                    decoration: BoxDecoration(
                      // Seçili olunca gradient (renk geçişi) eklenir
                      gradient: selectedOption == index
                          ? LinearGradient(
                        colors: [
                          AppColor.AppBarColor1,
                          AppColor.AppBarColor2,
                          AppColor.AppBarColor3
                        ], // Renk geçişi
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                          : null,
                      color: selectedOption == index
                          ? Colors.blue[100]
                          : Colors.white, // Seçili olunca arka plan rengi değişir
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          blurRadius: 5,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Center(
                      child: ListTile(
                        title: options[index],
                        leading: Radio<int>(
                          value: index,
                          groupValue: selectedOption,
                          onChanged: (int? value) {
                            if (value != null) {
                              Provider.of<PlansProvider>(context, listen: false).updatePlan(
                                  value);
                            }
                          },
                        ),
                        trailing: selectedOption == index
                            ? Icon(Icons.check_circle, color: Colors.green)
                            : null,
                      ),
                    ),
                  ),
                );
              }),
            );

          }
        ),
      ),
      drawer: LeftTabWidget(),
    );
  }
}
