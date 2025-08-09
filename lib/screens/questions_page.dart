import 'package:easy_manage/screens/main_page_screen.dart';
import 'package:easy_manage/services/supabase_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:multi_dropdown/multi_dropdown.dart';
import 'package:page_transition/page_transition.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../models/job_model.dart';
import '../utils/app_color.dart';
import '../utils/constants.dart';
import '../utils/utils.dart';

class QuestionsPage extends StatefulWidget {
  @override
  _QuestionsPageState createState() => _QuestionsPageState();
}

class _QuestionsPageState extends State<QuestionsPage> {
  final PageController _pageController = PageController();

  final _formKey1 = GlobalKey<FormState>();
  final _formKey2 = GlobalKey<FormState>();
  final _formKey3 = GlobalKey<FormState>();
  final _formKey4 = GlobalKey<FormState>();
  final _formKey5 = GlobalKey<FormState>();

  final controllerJob = MultiSelectController<JobModel>();
  final controllerInterests = MultiSelectController<String>();

  TextEditingController _salaryController = TextEditingController();
  TextEditingController _expectController = TextEditingController();
  final TextEditingController _rentController = TextEditingController();
  final TextEditingController _peopleController = TextEditingController();
  final TextEditingController _debtController = TextEditingController();
  int rent = 0;
  int people = 1;
  int dept = 0;

  final List<JobModel> jobs = [
    JobModel(name: "Doktor", averageSalary: 100000),
    JobModel(name: "Hemşire", averageSalary: 50000),
    JobModel(name: "Diş Hekimi", averageSalary: 70000),
    JobModel(name: "Psikolog", averageSalary: 50000),
    JobModel(name: "Eczacı", averageSalary: 70000),
    JobModel(name: "Fizyoterapist", averageSalary: 50000),
    JobModel(name: "Veteriner", averageSalary: 60000),
    JobModel(name: "Öğretmen", averageSalary: 50000),
    JobModel(name: "Üniversite Profesörü", averageSalary: 80000),
    JobModel(name: "Rehber Öğretmen", averageSalary: 60000),
    JobModel(name: "Yazılım Mühendisi", averageSalary: 55000),
    JobModel(name: "Elektrik-Elektronik Mühendisi", averageSalary: 60000),
    JobModel(name: "Makine Mühendisi", averageSalary: 45000),
    JobModel(name: "İnşaat Mühendisi", averageSalary: 45000),
    JobModel(name: "Veri Bilimci", averageSalary: 40000),
    JobModel(name: "Bilgisayar Programcısı", averageSalary: 65000),
    JobModel(name: "Avukat", averageSalary: 80000),
    JobModel(name: "Hakim", averageSalary: 85000),
    JobModel(name: "Savcı", averageSalary: 90000),
    JobModel(name: "Noter", averageSalary: 80000),
    JobModel(name: "Mimar", averageSalary: 50000),
    JobModel(name: "Grafik Tasarımcı", averageSalary: 55000),
    JobModel(name: "Moda Tasarımcısı", averageSalary: 45000),
    JobModel(name: "Ressam", averageSalary: 50000),
    JobModel(name: "Heykeltıraş", averageSalary: 50000),
    JobModel(name: "İç Mimar", averageSalary: 60000),
    JobModel(name: "Gazeteci", averageSalary: 70000),
    JobModel(name: "Editör", averageSalary: 75000),
    JobModel(name: "Reklamcı", averageSalary: 80000),
    JobModel(name: "Fotoğrafçı", averageSalary: 70000),
    JobModel(name: "Sosyal Medya Uzmanı", averageSalary: 50000),
    JobModel(name: "Muhasebeci", averageSalary: 40000),
    JobModel(name: "Finansal Danışman", averageSalary: 70000),
    JobModel(name: "Pazarlama Uzmanı", averageSalary: 40000),
    JobModel(name: "Satış Temsilcisi", averageSalary: 40000),
    JobModel(name: "İnsan Kaynakları Uzmanı", averageSalary: 40000),
    JobModel(name: "Elektrikçi", averageSalary: 50000),
    JobModel(name: "Tesisatçı", averageSalary: 50000),
    JobModel(name: "Marangoz", averageSalary: 55000),
    JobModel(name: "Şoför", averageSalary: 40000),
    JobModel(name: "Kaynakçı", averageSalary: 45000),
    JobModel(name: "Pilot", averageSalary: 150000),
    JobModel(name: "Aşçı", averageSalary: 45000),
    JobModel(name: "Çiftçi", averageSalary: 30000),
    JobModel(name: "Polis", averageSalary: 60000),
    JobModel(name: "Asker", averageSalary: 60000),
    JobModel(name: "Tur Rehberi", averageSalary: 70000),
    JobModel(name: "Öğrenci", averageSalary: 0),
  ];

  var interesting = [
    DropdownItem(label: 'Spor', value: "Spor"),
    DropdownItem(label: 'Eğlence', value: 'Eğlence'),
    DropdownItem(label: 'Alışveriş', value: 'Alışveriş'),
    DropdownItem(label: 'Müzik', value: 'Müzik'),
    DropdownItem(label: 'Bakım', value: 'Bakım'),
    DropdownItem(label: 'Seyahat', value: 'Seyahat'),
    DropdownItem(label: 'Eğitim', value: 'Eğitim'),
    DropdownItem(label: 'Sağlık', value: 'Sağlık'),
  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  late final List<Widget> pages = [
    Center(
      child: Padding(
        padding: EdgeInsets.only(bottom: Utils.getScreenHeight(context) / 10),
        child: Form(
          key: _formKey1,
          child: Row(
            children: [
              const Spacer(),
              const Text("MESLEĞİNİZ NEDİR"),
              const Padding(
                padding: EdgeInsets.only(left: 3, right: 10),
                child: Icon(FontAwesomeIcons.question),
              ),
              Expanded(
                flex: 2,
                child: MultiDropdown<JobModel>(
                  items: jobs.map<DropdownItem<JobModel>>((JobModel job) {
                    return DropdownItem<JobModel>(
                      value: job,
                      label: '${job.name}',
                    );
                  }).toList(),
                  controller: controllerJob,
                  enabled: true,
                  searchEnabled: true,
                  searchDecoration: const SearchFieldDecoration(
                    hintText: "Ara",
                  ),
                  maxSelections: 1,
                  chipDecoration: const ChipDecoration(
                    backgroundColor: Colors.yellow,
                    wrap: true,
                    runSpacing: 2,
                    spacing: 10,
                  ),
                  fieldDecoration: FieldDecoration(
                    hintText: 'Meslekler',
                    hintStyle: const TextStyle(color: Colors.black87),
                    prefixIcon: const Icon(FontAwesomeIcons.userDoctor),
                    showClearIcon: false,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  dropdownDecoration: DropdownDecoration(
                    marginTop: Utils.getScreenHeight(context) / 2.1,
                    maxHeight: Utils.getScreenHeight(context) / 1.6,
                    header: const Padding(
                      padding: EdgeInsets.all(8),
                      child: Text(
                        'Mesleğini Seç',
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  dropdownItemDecoration: DropdownItemDecoration(
                    selectedIcon:
                        const Icon(Icons.check_box, color: Colors.green),
                    disabledIcon: Icon(Icons.lock, color: Colors.grey.shade300),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Lütfen Mesleği Seçiniz';
                    }
                    return null;
                  },
                ),
              ),
              const Spacer()
            ],
          ),
        ),
      ),
    ),
    Center(
      child: Padding(
        padding: EdgeInsets.only(bottom: Utils.getScreenHeight(context) / 10),
        child: Form(
          key: _formKey2,
          child: Row(
            children: [
              const Spacer(),
              const Text("AYLIK NET KAZANCIN"),
              const Padding(
                padding: EdgeInsets.only(left: 3, right: 10),
                child: Icon(FontAwesomeIcons.question),
              ),
              SizedBox(
                width: Utils.getScreenWidth(context) / 4,
                child: TextFormField(
                  controller: _salaryController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Aylık Net Kazanç',
                    hintText: 'Örneğin: 5000₺',
                    prefixText: '₺ ',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Lütfen kazancınızı girin';
                    }
                    final parsedValue = int.tryParse(value);
                    if (parsedValue == null) {
                      return 'Lütfen geçerli bir sayı girin';
                    }
                    return null;
                  },
                ),
              ),
              const Spacer()
            ],
          ),
        ),
      ),
    ),
    Center(
      child: Padding(
        padding: EdgeInsets.only(bottom: Utils.getScreenHeight(context) / 10),
        child: Form(
          key: _formKey3,
          child: Row(
            children: [
              const Spacer(),
              const Text("NELERE PARA HARCARSIN"),
              const Padding(
                padding: EdgeInsets.only(left: 3, right: 10),
                child: Icon(FontAwesomeIcons.question),
              ),
              Expanded(
                flex: 2,
                child: MultiDropdown<String>(
                  items: interesting,
                  controller: controllerInterests,
                  enabled: true,
                  searchEnabled: true,
                  searchDecoration: const SearchFieldDecoration(
                    hintText: "Ara",
                  ),
                  chipDecoration: const ChipDecoration(
                    backgroundColor: Colors.yellow,
                    wrap: true,
                    runSpacing: 2,
                    spacing: 10,
                  ),
                  fieldDecoration: FieldDecoration(
                    hintText: 'İlgi Alanları',
                    hintStyle: const TextStyle(color: Colors.black87),
                    prefixIcon: const Icon(FontAwesomeIcons.masksTheater),
                    showClearIcon: false,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  dropdownDecoration: DropdownDecoration(
                    marginTop: Utils.getScreenHeight(context) / 2.1,
                    maxHeight: Utils.getScreenHeight(context) / 1.6,
                    header: const Padding(
                      padding: EdgeInsets.all(8),
                      child: Text(
                        'İlgilerini Seç',
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  dropdownItemDecoration: DropdownItemDecoration(
                    selectedIcon:
                        const Icon(Icons.check_box, color: Colors.green),
                    disabledIcon: Icon(Icons.lock, color: Colors.grey.shade300),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please select a country';
                    }
                    return null;
                  },
                ),
              ),
              const Spacer()
            ],
          ),
        ),
      ),
    ),
    Center(
      child: Padding(
        padding: EdgeInsets.only(bottom: Utils.getScreenHeight(context) / 10),
        child: Form(
          key: _formKey4,
          child: Row(
            children: [
              const Spacer(),
              const Text("HEDEF MİKTARIN"),
              const Padding(
                padding: EdgeInsets.only(left: 3, right: 10),
                child: Icon(FontAwesomeIcons.question),
              ),
              SizedBox(
                width: Utils.getScreenWidth(context) / 5,
                child: TextFormField(
                  controller: _expectController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Hedef Miktar',
                    hintText: 'Örneğin: 5000₺',
                    prefixText: '₺ ',
                    prefixIcon: Icon(FontAwesomeIcons.moneyBill),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Lütfen hedefinizi girin';
                    }
                    final parsedValue = int.tryParse(value);
                    if (parsedValue == null) {
                      return 'Lütfen geçerli bir sayı girin';
                    }
                    return null;
                  },
                ),
              ),
              Spacer(flex: 1,),
              const Text("BORÇ"),
              const Padding(
                padding: EdgeInsets.only(left: 3, right: 10),
                child: Icon(FontAwesomeIcons.question),
              ),
              SizedBox(
                width: Utils.getScreenWidth(context) / 5,
                child: TextFormField(
                  controller: _debtController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Borç Miktarı',
                    hintText: 'Örn: 1000',
                    prefixText: '₺ ',
                    prefixIcon: Icon(FontAwesomeIcons.coins),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      _debtController.text = '0'; // Otomatik 0 ata
                    }
                    return null; // Hata göstermiyoruz
                  },
                ),
              ),
              const Spacer()
            ],
          ),
        ),
      ),
    ),
    Center(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 100),
        child: Form(
          key: _formKey5,
          child: Row(
            children: [
              const Spacer(
                flex: 3,
              ),
              const Text("EV BİLGİLERİN"),
              const Padding(
                padding: EdgeInsets.only(left: 3, right: 10),
                child: Icon(FontAwesomeIcons.question),
              ),
              SizedBox(
                width: Utils.getScreenWidth(context) / 5,
                child: TextFormField(
                  controller: _rentController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Kira Bedeli',
                    hintText: 'Örn: 1000',
                    prefixText: '₺ ',
                    prefixIcon: Icon(FontAwesomeIcons.home),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      _rentController.text = '0'; // Otomatik 0 ata
                    }
                    return null; // Hata göstermiyoruz
                  },
                ),
              ),
              const Spacer(),
              SizedBox(
                  width: Utils.getScreenWidth(context) / 5,
                  child: TextFormField(
                    controller: _peopleController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Kişi Sayısı',
                      hintText: 'Örn: 3',
                      prefixIcon: Icon(Icons.person),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Kişi sayısını giriniz!';
                      }
                      int? inputValue = int.tryParse(value);
                      if (inputValue == null || inputValue < 1) {
                        return 'Kişi sayısı en az 1 olmalı!';
                      }
                      return null;
                    },
                  )),
              const Spacer(
                flex: 3,
              )
            ],
          ),
        ),
      ),
    ),
  ];

  void _nextPage() async{
    if (_formKey1.currentState?.validate() ?? false) {
      // Eğer 1. sayfa geçerliyse, bir sonraki sayfaya geç
      if (_pageController.page! < pages.length - 1) {
        _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    }
    if (_formKey2.currentState?.validate() ?? false) {
      // Eğer 1. sayfa geçerliyse, bir sonraki sayfaya geç
      if (_pageController.page! < pages.length - 1) {
        _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    }
    if (_formKey3.currentState?.validate() ?? false) {
      // Eğer 1. sayfa geçerliyse, bir sonraki sayfaya geç
      if (_pageController.page! < pages.length - 1) {
        _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    }
    if (_formKey4.currentState?.validate() ?? false) {
      // Eğer 1. sayfa geçerliyse, bir sonraki sayfaya geç
      if (_pageController.page! < pages.length - 1) {
        _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    }
    if (_formKey5.currentState?.validate() ?? false) {
      // Eğer 1. sayfa geçerliyse, bir sonraki sayfaya geç
      if (_pageController.page! < pages.length - 1) {
        _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }

      var data = {
        'salary': _salaryController.text,
        'job': controllerJob.selectedItems.single.label,
        'interests': controllerInterests.selectedItems.map((item) => item.value).toList(),
        'destination': _expectController.text,
        'persons': _peopleController.text,
        'rent': _rentController.text,
        'debt' : _debtController.text
      };

      bool result = await SupabaseService.sendData(data, context);
      if(result){
        Navigator.pushAndRemoveUntil(
          context,
          PageTransition(
            type: PageTransitionType.scale,
            alignment: Alignment.center,
            // Animasyon türü
            child: const MainPageScreen(),
            duration: const Duration(milliseconds: 700),
            // Animasyon süresi
            reverseDuration: const Duration(
                milliseconds: 600), // Geri dönüş süresi
          ),
              (Route<dynamic> route) => false, // Tüm ekranları kaldır.
        );
      }


    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: Utils.getScreenHeight(context) / 10,
        title: Text("Questions"),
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
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: pages.length,
                  itemBuilder: (context, index) {
                    return pages[index];
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SmoothPageIndicator(
                      controller: _pageController,
                      count: pages.length,
                      effect: const WormEffect(
                        dotHeight: 12,
                        dotWidth: 12,
                        activeDotColor: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 10),
              child: IconButton(
                onPressed: () {
                  if (_pageController.page! > 0) {
                    _pageController.previousPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                icon: const Icon(FontAwesomeIcons.arrowLeft),
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: IconButton(
                onPressed: _nextPage, // İleri butonu
                icon: const Icon(FontAwesomeIcons.arrowRight),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
