import 'package:easy_manage/providers/user_data_proider.dart';
import 'package:easy_manage/services/gemini_ai_service.dart';
import 'package:easy_manage/services/supabase_service.dart';
import 'package:easy_manage/widgets/left_tab_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../utils/app_color.dart';
import '../utils/utils.dart';

class GeminiAiScreen extends StatefulWidget {
  const GeminiAiScreen({super.key});

  @override
  State<GeminiAiScreen> createState() => _GeminiAiScreenState();
}

class _GeminiAiScreenState extends State<GeminiAiScreen> {
    var data = [];
  Future<void> initalize() async{

    var userdata = await SupabaseService.fetchUserData();
    data.add (await GeminiAiService.fetchAIResponse({'income' : userdata['extra_data']['salary'], 'rent' : userdata['extra_data']['rent'],'food':5000,'transport':3000, 'birikim' : userdata['extra_data']['destination']}));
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
                    Icon(FontAwesomeIcons.robot)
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
      body: Column(
        children: [
          Expanded(child: data.length > 0 ? ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {

              return Card(
                margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.all(16),
                  title: Text(
                    'Mali Yönetim Önerisi',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueAccent,
                    ),
                  ),
                  subtitle: Text(
                    data[index].toString(),
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                  trailing: Icon(
                    Icons.check_circle,
                    color: Colors.green,
                  ),
                ),
              );
          },) : Center(child: CircularProgressIndicator())),
        ],
      ),
      drawer: LeftTabWidget(),
    );
  }
}
