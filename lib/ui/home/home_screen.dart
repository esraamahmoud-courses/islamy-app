import 'package:flutter/material.dart';
import 'package:islamy_app/core/strings/app_strings.dart';
import 'package:islamy_app/ui/home/tabs/hadeth_tab.dart';
import 'package:islamy_app/ui/home/tabs/quran_tab.dart';
import 'package:islamy_app/ui/home/widgets/base_tab.dart';

import '../../core/theme/app_colors.dart';
import 'tabs/sebha_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;
  List<Widget> taps = [
    BaseTab(image: AppStrings.imgQuranBg, child: QuranTab()),
    BaseTab(image: AppStrings.imgHadethBg, child: HadethTab()),
    BaseTab(image: AppStrings.imgSebhaBg, child: SebhaScreen()),
    BaseTab(image: AppStrings.imgRadioBg, child: Placeholder()),
    BaseTab(image: AppStrings.imgTimeBg, child: Placeholder()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      resizeToAvoidBottomInset: false,
      body: taps[index],

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.gold,
        selectedItemColor: AppColors.white,
        unselectedItemColor: AppColors.black,
        showSelectedLabels: true,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        currentIndex: index,
        onTap: (newIndex) {
          index = newIndex;
          setState(() {});
        },
        items: [
          BottomNavigationBarItem(
            icon: _bottomNavigationBarWidget(AppStrings.icQuranTab, index == 0),
            label: AppStrings.labelQuran,
          ),
          BottomNavigationBarItem(
            icon: _bottomNavigationBarWidget(
              AppStrings.icHadethTab,
              index == 1,
            ),
            label: AppStrings.labelHadeth,
          ),
          BottomNavigationBarItem(
            icon: _bottomNavigationBarWidget(AppStrings.icSebhaTab, index == 2),
            label: AppStrings.labelSebha,
          ),
          BottomNavigationBarItem(
            icon: _bottomNavigationBarWidget(AppStrings.icRadioTab, index == 3),
            label: AppStrings.labelRadio,
          ),
          BottomNavigationBarItem(
            icon: _bottomNavigationBarWidget(AppStrings.icTimeTab, index == 4),
            label: AppStrings.labelTime,
          ),
        ],
      ),
    );
  }

  Widget _bottomNavigationBarWidget(String path, bool isSelected) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 600),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.black.withAlpha(100) : Colors.transparent,
        borderRadius: BorderRadius.circular(100),
      ),
      child: ImageIcon(AssetImage(path)),
    );
  }
}
