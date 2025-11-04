import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../home/views/home_view.dart';
import '../../library/views/library_view.dart';
import '../../search/views/search_view.dart';

class DashboardController extends GetxController {

  final RxInt tabIndex = 0.obs;

  final List<Widget> pages = [
    const HomeView(),
    const SearchView(),
    const LibraryView(),
  ];

  void changeTabIndex(int index) {
    tabIndex.value = index;
  }
}
