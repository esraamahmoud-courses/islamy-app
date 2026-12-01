import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamy_app/core/routes/app_routes.dart';
import 'package:islamy_app/core/theme/app_colors.dart';
import 'package:islamy_app/models/hadeth.dart';

import '../../../core/strings/app_strings.dart';
import '../../../core/theme/app_fonts.dart';

class HadethTab extends StatefulWidget {
  const HadethTab({super.key});

  @override
  State<HadethTab> createState() => _HadethTabState();
}

class _HadethTabState extends State<HadethTab> {
  List<Hadeth> ahadeth = [];

  @override
  void initState() {
    super.initState();
    _loadAhadeth();
  }

  Future<void> _loadAhadeth() async {
    for (int i = 1; i <= 50; i++) {
      var data = await rootBundle.loadString("assets/files/h${i}.txt");

      List<String> lines = data.trim().split("\n");
      String title = lines.first;
      String content = lines.sublist(1).join(" ");
      ahadeth.add(Hadeth(title, content));
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return ahadeth.isEmpty
        ? Center(child: CircularProgressIndicator(color: AppColors.gold))
        : Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: CarouselSlider.builder(
              itemCount: ahadeth.length,
              options: CarouselOptions(
                height: double.infinity,
                viewportFraction: 0.75,
                initialPage: 0,
                enableInfiniteScroll: true,
                reverse: true,

                enlargeCenterPage: true,
                enlargeFactor: 0.3,
                scrollDirection: Axis.horizontal,
              ),
              itemBuilder: (context, itemIndex, pageViewIndex) {
                return _hadethCard(ahadeth[itemIndex]);
              },
            ),
          );
  }

  Widget _hadethCard(Hadeth hadeth) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.hadethDetails,
          arguments: hadeth,
        );
      },
      child: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.gold,
          image: DecorationImage(
            image: AssetImage(AppStrings.hadithCardBackGround),
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Image.asset(
                    AppStrings.imgBottomDecorationDark,
                    width: double.infinity,
                  ),
                ],
              ),
            ),
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ImageIcon(
                        AssetImage(AppStrings.imgSuraLeftCorner),
                        color: AppColors.black,
                        size: 64,
                      ),
                      Expanded(
                        child: Text(
                          hadeth.title,
                          style: titleLarge(color: AppColors.black, size: 20),
                          textAlign: .center,
                        ),
                      ),
                      ImageIcon(
                        AssetImage(AppStrings.imgSuraRightCorner),
                        color: AppColors.black,
                        size: 64,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Text(
                            hadeth.content,
                            textAlign: .center,
                            style: bodyLarge(
                              weight: .bold,
                              color: AppColors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
