import 'package:flutter/material.dart';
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
                backgroundColor: theme.disabledColor.withOpacity(.3),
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
            Container(
              clipBehavior: Clip.hardEdge,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
              decoration: boxDecorationWithRoundedCorners(
                backgroundColor: theme.disabledColor.withOpacity(.3),
              ),
              child: Column(
                children: [
                  SizedBox(
                    child: Table(
                      border: const TableBorder(
                        horizontalInside:
                            BorderSide(color: Colors.black, width: 1),
                        verticalInside:
                            BorderSide(color: Colors.black, width: 1),
                      ),
                      columnWidths: <int, TableColumnWidth>{
                        0: FixedColumnWidth(size.width * .3),
                        1: const FlexColumnWidth(),
                      },
                      defaultVerticalAlignment:
                          TableCellVerticalAlignment.middle,
                      children: <TableRow>[
                        buildRow(theme, "rd", "DB00000000"),
                        buildRow(theme, "birth", "DB00000000"),
                        buildRow(theme, "rd", "DB00000000"),
                        buildRow(theme, "rd", "DB00000000"),
                        buildRow(theme, "rd", "DB00000000"),
                        buildRow(theme, "rd", "DB00000000"),
                        buildRow(theme, "rd", "DB00000000"),
                        buildRow(theme, "rd", "DB00000000"),
                        buildRow(theme, "rd", "DB00000000"),
                        buildRow(theme, "rd", "DB00000000"),
                      ],
                    ),
                  ),
                ],
              ),
            )
          ],
        ).paddingSymmetric(horizontal: size.width * .05),
      ),
    );
  }

  TableRow buildRow(ThemeData theme, String label, String rowData) {
    return TableRow(
      children: <Widget>[
        SizedBox(
          child: Row(
            children: [
              Icon(
                Icons.chrome_reader_mode_outlined,
                color: theme.colorScheme.primary,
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
