import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';

class HomeNavigationButtons extends StatefulWidget {
  const HomeNavigationButtons({super.key});

  @override
  State<HomeNavigationButtons> createState() => _HomeNavigationButtonsState();
}

class _HomeNavigationButtonsState extends State<HomeNavigationButtons> {
  List<HomeButtonModel> _homeButtons = [
    HomeButtonModel(
      icon: "",
      textId: "",
    ),
    HomeButtonModel(
      icon: "",
      textId: "",
    ),
    HomeButtonModel(
      icon: "",
      textId: "",
    ),
    HomeButtonModel(
      icon: "",
      textId: "",
    ),
    HomeButtonModel(
      icon: "",
      textId: "",
    ),
    HomeButtonModel(
      icon: "",
      textId: "",
    ),
  ];
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Container(
      height: size.height * .1,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: _homeButtons
            .map(
              (e) => AspectRatio(
                aspectRatio: 1 / 1,
                child: Placeholder(),
              ),
            )
            .toList(),
      ).paddingSymmetric(
          horizontal: size.width * .05, vertical: size.height * .018),
    );
  }
}

class HomeButtonModel {
  final String textId;
  final String icon;
  HomeButtonModel({
    required this.textId,
    required this.icon,
  });
}
