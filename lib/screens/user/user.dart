import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kgb/model/user_model.dart';
import 'package:kgb/provider/auth_provider.dart';
import 'package:kgb/utils/text_translate_util.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import './widgets/table.dart';
import './widgets/user_info.dart';

class UserInformationPage extends StatefulWidget {
  const UserInformationPage({
    super.key,
    required this.prevent,
    required this.getPrevention,
  });
  final Function() prevent;
  final bool Function() getPrevention;

  @override
  State<UserInformationPage> createState() => _UserInformationPageState();
}

class _UserInformationPageState extends State<UserInformationPage> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    ThemeData theme = Theme.of(context);
    UserModel userData = context.read<AuthProvider>().userData;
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
              percent: .69,
              progressColor: theme.colorScheme.primary,
              trailing: Text("69%"),
            ),
            20.height,
            UserDataBox(
              firstName: userData.firstName,
              lastName: userData.lastName,
              pro: "Profession",
              sex: "Male",
              avatar: userData.avatar,
            ),
            15.height,
            CustomUserDataTable(
              children: [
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
              textId: "essential_info",
              divider: <int, TableColumnWidth>{
                0: FixedColumnWidth(size.width * .3),
                1: const FlexColumnWidth(),
              },
            ),
            15.height,
            CustomUserDataTable(
              children: [
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
              ],
              textId: "activity_reward",
            ),
            15.height,
            CustomUserDataTable(
              children: [
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
              ],
              textId: "computer_skill",
            ),
            15.height,
            CustomUserDataTable(
              children: [
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
              ],
              textId: "course_enroll",
            ),
            15.height,
            CustomUserDataTable(
              children: [
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
              ],
              textId: "education",
            ),
            15.height,
            CustomUserDataTable(
              children: [
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
              ],
              textId: "language_skills",
            ),
            15.height,
            CustomUserDataTable(
              children: [
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
              ],
              textId: "profession",
            ),
            15.height,
            CustomUserDataTable(
              children: [
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
                buildActivityRow(theme),
              ],
              textId: "experiance",
            ),
            15.height,
          ],
        ).paddingSymmetric(horizontal: size.width * .05),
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
