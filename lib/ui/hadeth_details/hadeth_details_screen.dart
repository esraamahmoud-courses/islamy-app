import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamy_app/core/strings/app_strings.dart';
import 'package:islamy_app/core/theme/app_colors.dart';
import 'package:islamy_app/core/theme/app_fonts.dart';
import 'package:islamy_app/models/hadeth.dart';

class HadethDetailsScreen extends StatefulWidget {
  const HadethDetailsScreen({super.key});

  @override
  State<HadethDetailsScreen> createState() => _HadethDetailsScreenState();
}

class _HadethDetailsScreenState extends State<HadethDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    Hadeth hadeth = ModalRoute.of(context)?.settings.arguments as Hadeth;
    int index = 1;
    return Scaffold(
      backgroundColor: AppColors.black,

      appBar: AppBar(
        backgroundColor: AppColors.black,
        foregroundColor: AppColors.gold,
        centerTitle: true,
        surfaceTintColor: Colors.transparent,
        title: Text("Hadith ${index++}"),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Image.asset(
                  AppStrings.imgBottomDecoration,
                  width: double.infinity,
                ),
              ],
            ),
          ),
          Column(
            spacing: 16,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 9.0,
                  horizontal: 18,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(AppStrings.imgSuraLeftCorner),
                    Text(
                      hadeth.title,
                      style: titleMedium(color: AppColors.gold),
                    ),
                    Image.asset(AppStrings.imgSuraRightCorner),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 9.0,
                    horizontal: 18,
                  ),

                  child: hadeth.content.isEmpty
                      ? Center(
                          child: CircularProgressIndicator(
                            color: AppColors.gold,
                          ),
                        )
                      : Directionality(
                          textDirection: TextDirection.rtl,
                          child: SingleChildScrollView(
                            child: Column(
                              spacing: 16,
                              children: [
                                Text(
                                  hadeth.content,
                                  style: titleSmall(color: AppColors.gold)
                                      .copyWith(height: 2.5),
                                  textAlign: .center,
                                ),
                              ],
                            ),
                          ),
                        ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
