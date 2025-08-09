import 'package:easy_manage/utils/app_color.dart';
import 'package:easy_manage/utils/constants.dart';
import 'package:easy_manage/utils/utils.dart';
import 'package:easy_manage/widgets/left_tab_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/user_data_proider.dart';

class WorksManagerScreen extends StatefulWidget {
  const WorksManagerScreen({super.key});

  @override
  State<WorksManagerScreen> createState() => _WorksManagerScreenState();
}

class _WorksManagerScreenState extends State<WorksManagerScreen> {

  // Seçilen meslek
  String? selectedJob;
  int salary = 0;

  void initalization(){
    salary = Provider.of<UserProfileProvider>(context, listen: false).salary!;
    selectedJob = Provider.of<UserProfileProvider>(context, listen: false).job!;
    setState(() {

    });
  }
  
  int calculate_oran(maas){
    if(salary <= 0)
      return 0;
    return ((maas*100/salary) - 100).toInt();

  }

  @override
  void initState() {
    initalization();
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {

    // Seçilen mesleğe ait alt dalları al
    List<Map<String, dynamic>> subfields = selectedJob != null
        ? Constants.jobSubfields[selectedJob] ?? []
        : [];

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
                    Icon(Icons.business_center)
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
      body: Stack(
        children: [
          Column(
            children: [
              Row(
                children: [
                  Container(
                    height: Utils.getScreenHeight(context) / 4,
                    width: Utils.getScreenWidth(context),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                      Row(
                        children: [
                          Text("Maaşım : "),
                          Text("$salary",style: TextStyle(fontWeight: FontWeight.bold),)
                        ],
                      ),
                      Text("Aynı Meslekteki Ortalama Maaş : ${Constants.jobs[selectedJob]}"),
                    ],),
                  )
                ],
              ),
          
              // Meslek seçimi için Dropdown
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: DropdownButton<String>(
                  value: selectedJob,
                  hint: Text('Bir meslek seçin'),
                  isExpanded: true,
                  items: Constants.jobs.keys.map((String job) {
                    return DropdownMenuItem<String>(
                      value: job,
                      child: Text(job),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedJob = value;
                    });
                  },
                ),
              ),
              // Seçilen mesleğin alt dallarını gösteren ListView
              Expanded(
                child: subfields.isNotEmpty
                    ? ListView.builder(
                        itemCount: subfields.length,
                        itemBuilder: (context, index) {
                          final subfield = subfields[index];
                          final int maas = subfield['Maaş'];
                          final int oran = calculate_oran(maas); // Örnek sabit oran
                          final Color color = oran > 0 ? Colors.green : Colors.red;
                          final IconData icon =
                          oran > 0 ? Icons.arrow_upward : Icons.arrow_downward;
          
                          return ListTile(
                            leading: Icon(Icons.work, color: Colors.blue),
                            title: Text(subfield['Alt Dal']),
                            subtitle: Text("Maaş: ${maas} ₺"),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  icon,
                                  color: color,
                                  size: 28, // İkonun boyutunu artırdık
                                ),
                                SizedBox(width: 4), // İkon ile metin arasındaki boşluk
                                Text(
                                  "${oran > 0 ? '+' : ''}${oran}%",
                                  style: TextStyle(
                                    color: color,
                                    fontSize: 18, // Metin boyutunu artırdık
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            contentPadding: EdgeInsets.symmetric(horizontal: 16.0),
                          );
                        },
                      )
                    : Center(
                        child: Text(
                          selectedJob == null
                              ? 'Lütfen bir meslek seçin'
                              : 'Bu meslek için alt dal bulunamadı.',
                          style: TextStyle(fontSize: 16.0, color: Colors.grey),
                        ),
                      ),
              ),
            ],
          ),
        ],
      ),
      drawer: LeftTabWidget(),
    );
  }
}
