import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
//import 'package:notesproject/Nots.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:notesproject/views/home_page.dart';

class Carousel extends StatefulWidget {
  const Carousel({super.key});

  @override
  State<Carousel> createState() => _NotsState();
}

class _NotsState extends State<Carousel> {
  int currentIndex = 0;
  final List<String> imgList = [
    'Assets/image/carsours2.jpeg',
    'Assets/image/carsours3.jpeg',
    'Assets/image/carsours4.jpeg',
    'Assets/image/carsours5.jpeg',
  ];
  void _toggleLanguage(BuildContext context) {
    if (context.locale.languageCode == 'en') {
      context.setLocale(const Locale('ar'));
    } else {
      context.setLocale(const Locale('en'));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 13, 0, 34),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 13, 0, 34),
        actions: [
          TextButton(
            onPressed: () => _toggleLanguage(context),
            child: Text(
              'language'.tr(),
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 40),
              CarouselSlider(
                options: CarouselOptions(
                  height: 250,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  viewportFraction: 0.8,
                  aspectRatio: 16 / 9,
                  onPageChanged: (index, reason) {
                    setState(() {
                      currentIndex = index; // تحديث المؤشر
                    });
                  },
                ),
                items: imgList.map((item) {
                  return ClipRRect(
                    // borderRadius: BorderRadius.circular(15),
                    child: Image.asset(item, fit: BoxFit.cover, width: 600),
                  );
                }).toList(),
              ),
              /*  const Icon(
                  Icons.linear_scale_rounded,
                  color: Colors.deepOrange,
                  size: 30,
                ),
                */

              //Dots Indicator
              SizedBox(height: 60),
              Text(
                'Create your Nots & share  with your team'.tr(),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 230, 223, 223),
                ),
              ),
              Text(
                'with your team'.tr(),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 230, 223, 223),
                ),
              ),
              Text(
                'for your daily Tasks sir reminders'.tr(),
                style: TextStyle(color: Color.fromARGB(255, 218, 206, 206)),
              ),
              SizedBox(height: 60),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Row(
                    children: imgList.asMap().entries.map((entry) {
                      return Container(
                        width: currentIndex == entry.key ? 8.0 : 8.0,
                        height: 8.0,
                        margin: const EdgeInsets.symmetric(horizontal: 4.0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: currentIndex == entry.key
                              ? const Color.fromARGB(255, 252, 242, 239)
                              : const Color.fromARGB(225, 124, 123, 123),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(width: 30),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => HomePage()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      fixedSize: const Size(110, 30),
                      backgroundColor: const Color.fromARGB(255, 68, 4, 185),
                    ),
                    child: Text(
                      'Next'.tr(),
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
