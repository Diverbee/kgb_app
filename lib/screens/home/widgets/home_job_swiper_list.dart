import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:kgb/utils/text_translate_util.dart';
import 'package:nb_utils/nb_utils.dart';

class HomeJobSwiperList extends StatefulWidget {
  const HomeJobSwiperList({super.key});

  @override
  State<HomeJobSwiperList> createState() => _HomeJobSwiperListState();
}

class _HomeJobSwiperListState extends State<HomeJobSwiperList> {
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
                child: ListView.builder(
                  itemCount: 5,
                  physics: const NeverScrollableScrollPhysics(),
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
      clipBehavior: Clip.hardEdge,
      child: SizedBox(
        height: size.height * .55 / 5,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  child: Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: Text(
                          "title",
                          style: theme.textTheme.titleSmall!.copyWith(
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      2.height,
                      SizedBox(
                        width: double.infinity,
                        child: Text(
                          "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy",
                          style: theme.textTheme.bodyMedium!.copyWith(
                            overflow: TextOverflow.fade,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ).expand(),
                      2.height,
                      SizedBox(
                        width: double.infinity,
                        child: Text(
                          "addtional",
                          style: theme.textTheme.titleSmall!.copyWith(
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ).expand(),
                5.width,
                SizedBox(
                  width: size.width * .2,
                  child: Placeholder(),
                ),
              ],
            ).paddingAll(10);
          },
        ),
      ),
    );
  }
}
