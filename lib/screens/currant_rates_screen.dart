import 'dart:convert';
import 'package:easy_manage/services/currency_api_service.dart';
import 'package:easy_manage/utils/app_color.dart';
import 'package:easy_manage/utils/utils.dart';
import 'package:easy_manage/widgets/left_tab_widget.dart';
import 'package:flutter/material.dart';


class CurrencyPage extends StatefulWidget {
  @override
  State<CurrencyPage> createState() => _CurrencyPageState();
}

class _CurrencyPageState extends State<CurrencyPage> {
  String response = '''
  {
    "success": true,
    "result": {
      "base": "USD",
      "lastupdate": "Dec 29, 2024 12:46 UTC",
      "data": [
        {"code": "ARS", "name": "Argentine Peso", "rate": 1028.5013, "calculatedstr": "10285.01", "calculated": 10285.01},
        {"code": "AUD", "name": "Australian Dollar", "rate": 1.609172, "calculatedstr": "16.09", "calculated": 16.09},
        {"code": "BHD", "name": "Bahraini Dinar", "rate": 0.376, "calculatedstr": "3.76", "calculated": 3.76},
        {"code": "BWP", "name": "Botswana Pula", "rate": 13.791494, "calculatedstr": "137.91", "calculated": 137.91},
        {"code": "BRL", "name": "Brazilian Real", "rate": 6.196395, "calculatedstr": "61.96", "calculated": 61.96},
        {"code": "BND", "name": "Bruneian Dollar", "rate": 1.358754, "calculatedstr": "13.59", "calculated": 13.59}
      ]
    }
  }
  ''';
  var data = {};
  void initalize() async{
    data = await CurrencyApiService.fetchCurrencyMoneyData();

    setState(() {

    });
  }

  @override
  void initState() {
    initalize();
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // JSON verisini çözümleyin

    List<dynamic> currencyData = data['result']['data'];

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
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: currencyData != null ?Column(
          children: [
            Text(
              'Last Update: ${data['result']['lastupdate']}',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Expanded(
              child: DataTable(
                columns: [
                  DataColumn(label: Text('Code')),
                  DataColumn(label: Text('Currency')),
                  DataColumn(label: Text('Rate')),
                  DataColumn(label: Text('Calculated')),
                ],
                rows: currencyData
                    .map((currency) => DataRow(cells: [
                  DataCell(Text(currency['code'])),
                  DataCell(Text(currency['name'])),
                  DataCell(Text(currency['rate'].toString())),
                  DataCell(Text(currency['calculatedstr'])),
                ]))
                    .toList(),
              ),
            ),
          ],
        ) : CircularProgressIndicator(),
      ),
      drawer: LeftTabWidget(),
    );
  }
}
