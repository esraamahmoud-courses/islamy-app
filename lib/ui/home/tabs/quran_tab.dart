import 'package:flutter/material.dart';
import 'package:islamy_app/core/routes/app_routes.dart';
import 'package:islamy_app/core/strings/app_strings.dart';
import 'package:islamy_app/core/theme/app_colors.dart';
import 'package:islamy_app/models/sura.dart';

import '../../../core/theme/app_fonts.dart';

class QuranTab extends StatelessWidget {
  const QuranTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16,
      children: [
        TextField(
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
              SliverList.separated(
                itemBuilder: (_, index) => _suraCard(surasList[index], context),
                separatorBuilder: (_, _) =>
                    Divider(color: AppColors.white, indent: 40, endIndent: 40),
                itemCount: surasList.length,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _suraCard(Sura sura, BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.suraDetails, arguments: sura);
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
