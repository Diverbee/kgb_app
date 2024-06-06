import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:kgb/utils/text_translate_util.dart';
import 'package:nb_utils/nb_utils.dart';

class HomeJobSwiperGrid extends StatefulWidget {
  const HomeJobSwiperGrid({super.key});

  @override
  State<HomeJobSwiperGrid> createState() => _HomeJobSwiperGridState();
}

class _HomeJobSwiperGridState extends State<HomeJobSwiperGrid> {
  int selectedIndex = 0;
  int totalAmount = 8;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    ThemeData theme = Theme.of(context);

    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: size.width * .5,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      StringUtils.translate(context, "job_section"),
                      style: theme.textTheme.bodyLarge,
                    ),
                    8.width,
                    GestureDetector(
                      onTap: () {
                        // TODO: crate more option on job selection
                      },
                      child: Text(
                        StringUtils.translate(context, "show_more"),
                        style: theme.textTheme.bodySmall!.copyWith(
                          color: theme.hintColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                child: Text(
                  "${selectedIndex + 1}/$totalAmount",
                  style: theme.textTheme.bodyLarge!.copyWith(
                    color: theme.hintColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              )
            ],
          ).paddingSymmetric(horizontal: size.width * .05, vertical: 15),
        ),
        SizedBox(
          height: size.height * .65,
          child: Swiper(
            onIndexChanged: (value) {
              setState(() {
                selectedIndex = value;
              });
            },
            itemCount: totalAmount,
            itemBuilder: (context, index) {
              return Container(
                padding: EdgeInsets.symmetric(
                  horizontal: size.width * .05,
                ),
                child: GridView.builder(
                  itemCount: 6,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisExtent: size.height * .6 / 3,
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 15,
                  ),
                  itemBuilder: (context, index) {
                    return buildInfoBox(theme, size);
                  },
                ),
              );
            },
          ),
        ).paddingOnly(bottom: 20),
      ],
    );
  }

  Widget buildInfoBox(
    ThemeData theme,
    Size size,
  ) {
    return Card(
      surfaceTintColor: theme.colorScheme.background,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Column(
            children: [
              SizedBox(
                height: constraints.maxHeight * .34,
                child: Placeholder(),
              ),
              5.height,
              SizedBox(
                height: constraints.maxHeight * .36,
                child: Text(
                  "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum",
                  style: theme.textTheme.labelMedium!.copyWith(
                    overflow: TextOverflow.fade,
                  ),
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Text(
                      'data',
                      style: theme.textTheme.labelMedium!.copyWith(
                        letterSpacing: .8,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: Text(
                      'data',
                      style: theme.textTheme.labelMedium!.copyWith(
                        letterSpacing: .8,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ).expand(),
            ],
          ).paddingSymmetric(horizontal: constraints.maxWidth * .08);
        },
      ),
    );
  }
}
