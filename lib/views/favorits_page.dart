import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('favorites'.tr()), // من ملفات الترجمة
      ),
      body: const Center(child: Text('لا توجد ملاحظات مفضلة حالياً')),
    );
  }
}
