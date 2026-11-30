import 'package:flutter/material.dart';
import 'package:islamy_app/core/strings/app_strings.dart';

class BaseTab extends StatelessWidget {
  final String image;
  final Widget child;

  const BaseTab({super.key, required this.image, required this.child});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Container(
      width: size.width,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Image.asset(AppStrings.imgTitleLogo, width: size.width * .7),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: size.height * .02),
                child: child,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
