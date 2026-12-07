import 'package:flutter/material.dart';
import 'package:islamy_app/core/routes/app_routes.dart';
import 'package:islamy_app/core/strings/app_strings.dart';
import 'package:islamy_app/core/theme/app_colors.dart';
import 'package:islamy_app/models/sura.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/theme/app_fonts.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<Sura> searchList = [];
  List<Sura> mostRecentList = [];

  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _getMostRecentList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16,
      children: [
        TextField(
          onChanged: _search,
          controller: searchController,

          style: labelMedium(color: AppColors.white, weight: .bold),
          decoration: InputDecoration(
            hintText: AppStrings.hintTextSearchQuranTab,
            hintStyle: labelMedium(color: AppColors.white, weight: .bold),
            filled: true,
            fillColor: AppColors.black.withAlpha(70),
            prefixIcon: ImageIcon(
              AssetImage(AppStrings.icQuranTab),
              color: AppColors.gold,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: AppColors.gold),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: AppColors.gold),
            ),
          ),
        ),
        Expanded(
          child: CustomScrollView(
            slivers: [
              if (searchList.isEmpty && searchController.text.isEmpty)
                ..._homeBody(context),
              if (searchList.isNotEmpty || searchController.text.isNotEmpty)
                _searchBody(context),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _onSurePress(String sureId) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    List<String> mostRecentId =
        preferences.getStringList("mostRecentList") ?? [];
    print(mostRecentId);
    if (mostRecentId.contains(sureId)) {
      mostRecentId.remove(sureId);
    }

    await preferences.setStringList("mostRecentList", [
      sureId,
      ...mostRecentId,
    ]);

    _getMostRecentList();
  }

  Future<void> _getMostRecentList() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    List<String> mostRecentId =
        preferences.getStringList("mostRecentList") ?? [];
    mostRecentList = [];
    for (var index in mostRecentId) {
      mostRecentList.add(surasList[int.parse(index)]);
    }

    setState(() {});
  }

  void _search(String input) {
    if (input.isEmpty) {
      setState(() {
        searchList = [];
      });
    }

    if (RegExp(r'^[a-zA-Z-]+$').hasMatch(input)) {
      // search in english names
      searchList = surasList
          .where(
            (sura) => sura.nameEn.toLowerCase().contains(input.toLowerCase()),
          )
          .toList();
    } else if (RegExp(r'^[\u0600-\u06FF\s]+$').hasMatch(input)) {
      //search in arabic namesذ
      searchList = surasList
          .where((sura) => sura.nameAr.contains(input))
          .toList();
    }
    setState(() {});
  }

  List<Widget> _homeBody(BuildContext context) {
    return mostRecentList.isNotEmpty
        ? [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  AppStrings.titleMostRecent,
                  style: labelMedium(weight: .bold, size: 18),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 150,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (_, index) =>
                      _mostRecentCard(mostRecentList[index], context),
                  separatorBuilder: (_, _) => Divider(
                    color: AppColors.white,
                    indent: 10,
                    endIndent: 10,
                  ),
                  itemCount: mostRecentList.length,
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  AppStrings.titleSuraList,
                  style: labelMedium(weight: .bold, size: 18),
                ),
              ),
            ),
            SliverList.separated(
              itemBuilder: (_, index) => _suraCard(surasList[index], context),
              separatorBuilder: (_, _) =>
                  Divider(color: AppColors.white, indent: 40, endIndent: 40),
              itemCount: surasList.length,
            ),
          ]
        : [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  AppStrings.titleSuraList,
                  style: labelMedium(weight: .bold, size: 18),
                ),
              ),
            ),
            SliverList.separated(
              itemBuilder: (_, index) => _suraCard(surasList[index], context),
              separatorBuilder: (_, _) =>
                  Divider(color: AppColors.white, indent: 40, endIndent: 40),
              itemCount: surasList.length,
            ),
          ];
  }

  Widget _mostRecentCard(Sura sura, BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.suraDetails, arguments: sura);
        _onSurePress(sura.id.toString());
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.gold,
          borderRadius: BorderRadius.circular(20),
        ),

        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 8,
              children: [
                Text(sura.nameEn, style: titleMedium(color: AppColors.black)),
                Text(sura.nameAr, style: titleMedium(color: AppColors.black)),
                Text(
                  "${sura.versesNumber} Verses",
                  style: labelSmall(color: AppColors.black, weight: .bold),
                ),
              ],
            ),
            Image.asset(AppStrings.imgMostRecent),
          ],
        ),
      ),
    );
  }

  Widget _searchBody(BuildContext context) {
    if (searchList.isEmpty) {
      return SliverToBoxAdapter(
        child: Text(AppStrings.emptySearchList, style: bodyLarge()),
      );
    }
    return SliverList.separated(
      itemBuilder: (_, index) => _suraCard(searchList[index], context),
      separatorBuilder: (_, _) =>
          Divider(color: AppColors.white, indent: 40, endIndent: 40),
      itemCount: searchList.length,
    );
  }

  Widget _suraCard(Sura sura, BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.suraDetails, arguments: sura);
        _onSurePress(sura.id.toString());
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          spacing: 16,
          children: <Widget>[
            Stack(
              alignment: .center,
              children: [
                ImageIcon(
                  AssetImage(AppStrings.imgSuraNumber),
                  color: AppColors.white,
                  size: 64,
                ),
                Text((sura.id + 1).toString(), style: labelLarge(size: 16)),
              ],
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(sura.nameEn, style: titleSmall()),
                  Text(
                    "${sura.versesNumber} Verses",
                    style: labelSmall(weight: .bold),
                  ),
                ],
              ),
            ),
            Text(sura.nameAr, style: titleSmall()),
          ],
        ),
      ),
    );
  }
}
