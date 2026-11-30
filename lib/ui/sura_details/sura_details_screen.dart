import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamy_app/core/strings/app_strings.dart';
import 'package:islamy_app/core/theme/app_colors.dart';
import 'package:islamy_app/core/theme/app_fonts.dart';
import 'package:islamy_app/models/sura.dart';

class SuraDetailsScreen extends StatefulWidget {
  final Sura sura;

  const SuraDetailsScreen({super.key, required this.sura});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  String? content;

  @override
  void initState() {
    super.initState();
    _loadSura();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,

      appBar: AppBar(
        backgroundColor: AppColors.black,
        foregroundColor: AppColors.gold,
        centerTitle: true,
        surfaceTintColor: Colors.transparent,
        title: Text(widget.sura.nameEn),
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
                      widget.sura.nameAr,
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

                  child: content == null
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
                                  content!,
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

  Future<void> _loadSura() async {
    var data = await rootBundle.loadString(
      "assets/files/${widget.sura.id + 1}.txt",
    );
    List<String> verses = data.trim().split("\n");
    String content = "";
    for (int i = 0; i < verses.length; i++) {
      content += "${verses[i]}[${i + 1}] ";
    }
    this.content = content;

    setState(() {});
  }
}
