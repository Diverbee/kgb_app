import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:kgb/utils/text_translate_util.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:percent_indicator/percent_indicator.dart';

class UserInformationPage extends StatefulWidget {
  const UserInformationPage({super.key});

  @override
  State<UserInformationPage> createState() => _UserInformationPageState();
}

class _UserInformationPageState extends State<UserInformationPage> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    ThemeData theme = Theme.of(context);
    return Scrollbar(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            10.height,
            /* ---------------------------- percent indicator --------------------------- */
            LinearPercentIndicator(
              //TODO Account percent indicator
              lineHeight: 5,
              percent: .67,
              progressColor: theme.colorScheme.primary,
              trailing: Text("67%"),
            ),
            20.height,
            Container(
              decoration: boxDecorationWithRoundedCorners(
                backgroundColor: theme.disabledColor.withOpacity(.1),
              ),
              clipBehavior: Clip.hardEdge,
              height: size.height * .12,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    margin: const EdgeInsets.only(left: 15),
                    clipBehavior: Clip.antiAliasWithSaveLayer,
                    decoration: boxDecorationWithRoundedCorners(
                      backgroundColor: theme.colorScheme.primary,
                      // TODO create profile image by using decoration image
                    ),
                    height: size.height * .1,
                    child: const AspectRatio(
                      aspectRatio: 1 / 1,
                    ),
                  ),
                  10.width,
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "firstname lastname",
                          // TODO full user name here
                          style: theme.textTheme.titleLarge!.copyWith(
                            overflow: TextOverflow.fade,
                          ),
                        ),
                        Text(
                          // TODO Profession here
                          "Profession",
                          style: theme.textTheme.titleMedium!.copyWith(
                            overflow: TextOverflow.fade,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Center(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: radius(100),
                                  color: theme.colorScheme.primary,
                                ),
                                height: 10,
                                width: 10,
                              ),
                            ),
                            5.width,
                            Text(
                              // TODO sex section
                              "sex",
                              style: theme.textTheme.titleMedium!.copyWith(
                                overflow: TextOverflow.fade,
                              ),
                            ).expand(),
                          ],
                        ),
                      ],
                    ),
                  ).expand(),
                  Container(
                    alignment: Alignment.topCenter,
                    child: IconButton(
                      //TODO user edit data
                      onPressed: () {},
                      color: theme.colorScheme.onSecondary,
                      iconSize: 20,
                      icon: Icon(Icons.edit),
                    ),
                  ),
                ],
              ),
            ),
            15.height,
            buildTable(
              theme,
              size,
              [
                buildRow(theme, "rd", "DB00000000",
                    icon: Icons.chrome_reader_mode_outlined),
                buildRow(theme, "birth_date", "2000-01-01",
                    icon: Icons.date_range),
                buildRow(theme, "address",
                    "Mongolia, Ulaanbaatar, BZD, 12 district, 12 apartment",
                    icon: Icons.location_on_outlined),
                buildRow(theme, "phone", "98989898",
                    icon: CupertinoIcons.phone),
                buildRow(theme, "phone_2", "90909090",
                    icon: CupertinoIcons.phone),
                buildRow(theme, "email", "example@mail.mn",
                    icon: CupertinoIcons.mail),
                buildRow(theme, "married", "true",
                    icon: Icons.switch_account_outlined),
                buildRow(theme, "tax_book", "true", icon: Icons.note_outlined),
                buildRow(theme, "driver_licence", "A, B, C",
                    icon: CupertinoIcons.rectangle_paperclip),
                buildRow(theme, "address_status", "self",
                    icon: CupertinoIcons.lasso),
              ],
              "essential_info",
              divider: <int, TableColumnWidth>{
                0: FixedColumnWidth(size.width * .3),
                1: const FlexColumnWidth(),
              },
            ),
            15.height,
            buildTable(
              theme,
              size,
              [
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
              ],
              "activity_reward",
            ),
            15.height,
            buildTable(
              theme,
              size,
              [
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
              ],
              "computer_skill",
            ),
            15.height,
            buildTable(
              theme,
              size,
              [
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
              ],
              "course_enroll",
            ),
            15.height,
            buildTable(
              theme,
              size,
              [
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
              ],
              "education",
            ),
            15.height,
            buildTable(
              theme,
              size,
              [
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
              ],
              "language_skills",
            ),
            15.height,
            buildTable(
              theme,
              size,
              [
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
              ],
              "profession",
            ),
            15.height,
            buildTable(
              theme,
              size,
              [
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
              ],
              "experiance",
            ),
            15.height,
          ],
        ).paddingSymmetric(horizontal: size.width * .05),
      ),
    );
  }

  Widget buildTable(
      ThemeData theme, Size size, List<TableRow> children, String textId,
      {Map<int, TableColumnWidth>? divider}) {
    return Container(
      clipBehavior: Clip.hardEdge,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: boxDecorationWithRoundedCorners(
        backgroundColor: theme.disabledColor.withOpacity(.1),
      ),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: Text(
              StringUtils.translate(context, textId),
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge!.copyWith(
                shadows: [
                  Shadow(
                    color: theme.colorScheme.onSecondary,
                    offset: const Offset(0, -5),
                  )
                ],
                color: Colors.transparent,
                decoration: TextDecoration.underline,
                decorationThickness: 2,
              ),
            ),
          ),
          20.height,
          SizedBox(
            child: Table(
              border: TableBorder(
                horizontalInside:
                    BorderSide(color: theme.disabledColor, width: 1),
                verticalInside:
                    BorderSide(color: theme.disabledColor, width: 1),
              ),
              columnWidths: divider ??
                  <int, TableColumnWidth>{
                    0: FixedColumnWidth(size.width * .2),
                    1: FixedColumnWidth(size.width * .2),
                    2: const FlexColumnWidth(),
                  },
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              children: children,
            ),
          ),
        ],
      ),
    );
  }

  TableRow buildActivityRow(ThemeData theme) {
    return TableRow(
      children: <Widget>[
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            "rowData",
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(10),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            "rowData",
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(10),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            "rowData",
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall,
          ).paddingAll(10),
        ),
      ],
    );
  }

  TableRow buildRow(ThemeData theme, String label, String rowData,
      {IconData? icon}) {
    return TableRow(
      children: <Widget>[
        SizedBox(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                icon ?? Icons.chrome_reader_mode_outlined,
                color: theme.colorScheme.primary,
                size: 22,
              ),
              5.width,
              Text(
                StringUtils.translate(context, label),
                style: theme.textTheme.titleSmall!.copyWith(
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.center,
              ).expand(),
              5.width,
            ],
          ),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            rowData,
            textAlign: TextAlign.center,
          ).paddingAll(10),
        ),
      ],
    );
  }
}
