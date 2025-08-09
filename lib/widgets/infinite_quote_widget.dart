import 'dart:async';

import 'package:easy_manage/utils/constants.dart';
import 'package:easy_manage/utils/utils.dart';
import 'package:flutter/material.dart';

class InfiniteQuoteWidget extends StatefulWidget {
  @override
  _InfiniteQuoteWidgetState createState() => _InfiniteQuoteWidgetState();
}

class _InfiniteQuoteWidgetState extends State<InfiniteQuoteWidget> {
  late PageController _pageController;
  int _currentPage = 1000; // Orta bir sayfadan başlayalım


  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentPage);
    _startAutoScroll();
  }

  void _startAutoScroll() {
    Timer.periodic(Duration(seconds: 4), (Timer timer) {
      _nextPage();
    });
  }

  void _nextPage() {
    if(mounted) {
      setState(() {
        _currentPage++;
      });

      _pageController.animateToPage(_currentPage,
          duration: Duration(milliseconds: 1000), curve: Curves.easeInOutCubic);
    }
  }

  void _previousPage() {
    if(mounted) {
      setState(() {
        _currentPage--;
      });

      _pageController.animateToPage(
        _currentPage,
        duration: Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Widget _buildQuoteBox(String quote, String imagePath,String name) {
    return Container(
      width: Utils.getScreenWidth(context) / 7,
      height: Utils.getScreenHeight(context) / 3,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              '"$quote"',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                backgroundColor: Colors.black.withOpacity(0.5),
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Text(
            '$name',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              backgroundColor: Colors.black.withOpacity(0.8),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return SizedBox(
      width: size.width / 4,
      child: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            scrollDirection: Axis.vertical,
            itemBuilder: (context, index) {
              final quote = Constants.quotes[index % Constants.quotes.length]['quote']!;
              final imagePath = Constants.quotes[index % Constants.quotes.length]['imagePath']!;
              final imageName = Constants.quotes[index % Constants.quotes.length]['name']!;
              return Center(
                child: _buildQuoteBox(quote, imagePath, imageName),
              );
            },
          ),
          Align(
            alignment: Alignment.topCenter,
            child: IconButton(
              onPressed: _previousPage,
              icon: Icon(Icons.keyboard_arrow_up,
                  size: 40, color: Colors.black.withOpacity(0.7)),
              tooltip: "Yukarı Git",
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: IconButton(
              onPressed: _nextPage,
              icon: Icon(Icons.keyboard_arrow_down,
                  size: 40, color: Colors.black.withOpacity(0.7)),
              tooltip: "Aşağı Git",
            ),
          ),
        ],
      ),
    );
  }
}
