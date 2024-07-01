import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_expandable_table/flutter_expandable_table.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:kgb/api/info_ql.dart';
import 'package:kgb/api/mutate_info.dart';
import 'package:kgb/constant/config.dart';
import 'package:kgb/model/activity_info_model.dart';
import 'package:kgb/model/computer_skill_info_model.dart';
import 'package:kgb/model/education_model.dart';
import 'package:kgb/model/enrollment_model.dart';
import 'package:kgb/model/essential_info_model.dart';
import 'package:kgb/model/language_skill_model.dart';
import 'package:kgb/model/my_certificate_model.dart';
import 'package:kgb/model/user_model.dart';
import 'package:kgb/model/work_places_model.dart';
import 'package:kgb/provider/auth_provider.dart';
import 'package:kgb/utils/form_input_model.dart';
import 'package:kgb/utils/text_translate_util.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:obscure_widget/obscure_widget.dart';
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
            Query(
              options: QueryOptions(
                document: gql(InfoQL.myInfo),
              ),
              builder: (result, {fetchMore, refetch}) {
                if (result.data?['myInformation'] != null) {
                  EssentailInfoModel user =
                      EssentailInfoModel.fromMap(result.data!['myInformation']);
                  return CustomUserDataTable(
                    //TODO editData
                    editData: EditDataModel(
                      fields: [],
                      mutation: '',
                    ),
                    //!
                    children: [
                      buildRow(theme, "rd",
                          user.registerNumber ?? StringUtils.noData(context),
                          icon: Icons.chrome_reader_mode_outlined),
                      buildRow(theme, "birth_date",
                          user.birthDate ?? StringUtils.noData(context),
                          icon: Icons.date_range),
                      buildRow(theme, "address",
                          user.address ?? StringUtils.noData(context),
                          icon: Icons.location_on_outlined),
                      buildRow(theme, "phone", user.phone,
                          icon: CupertinoIcons.phone),
                      buildRow(theme, "phone_2",
                          user.phone2 ?? StringUtils.noData(context),
                          icon: CupertinoIcons.phone),
                      buildRow(theme, "email", user.email,
                          icon: CupertinoIcons.mail),
                      buildRow(
                          theme,
                          "married",
                          user.isMarried == null
                              ? StringUtils.translate(context, "not_married")
                              : user.isMarried!
                                  ? StringUtils.translate(context, "married")
                                  : StringUtils.translate(
                                      context, "not_married"),
                          icon: Icons.switch_account_outlined),
                      buildRow(
                          theme,
                          "tax_book",
                          user.haveTaxBook == null
                              ? StringUtils.translate(context, 'have')
                              : user.haveTaxBook!
                                  ? StringUtils.translate(context, 'have')
                                  : StringUtils.translate(context, 'dont_have'),
                          icon: Icons.note_outlined),
                      buildRow(theme, "driver_licence", checkUserDriver(user),
                          icon: CupertinoIcons.rectangle_paperclip),
                      buildRow(theme, "address_status",
                          "status_${user.addressStatus.toLowerCase()}",
                          icon: CupertinoIcons.lasso),
                    ],
                    textId: "essential_info",
                    divider: <int, TableColumnWidth>{
                      0: FixedColumnWidth(size.width * .3),
                      1: const FlexColumnWidth(),
                    },
                  );
                }

                return SizedBox(
                  height: size.height * .55,
                  child: Center(
                    child: Image.asset(
                      SKImages.loadingGIF,
                      width: 100,
                    ),
                  ),
                );
              },
            ),
            15.height,
            Query(
              options: QueryOptions(
                document: gql(InfoQL.myActivity),
              ),
              builder: (result, {fetchMore, refetch}) {
                if (result.data?['myActivityRewards'] != null) {
                  List<ActivityRewardModel> activity =
                      (result.data?['myActivityRewards'] as List)
                          .map((e) => ActivityRewardModel.fromMap(e))
                          .toList();
                  return CustomUserDataTable(
                    //TODO editData
                    editData: EditDataModel(
                      fields: [
                        FormInputModel(
                          label: "name",
                          hint: "name_hint",
                          dataName: "name",
                        ),
                        FormInputModel(
                          label: "description",
                          hint: "description_hint",
                          dataName: "description",
                        ),
                        FormInputModel(
                          label: "time",
                          hint: "time_hint",
                          dataName: "time",
                        ),
                      ],
                      mutation: InfoMutationCreateQL.createActivityReward,
                    ),
                    //!
                    children: activity
                        .map(
                          (e) => buildActivityRow(
                              theme,
                              e.name ?? StringUtils.noData(context),
                              e.time ?? StringUtils.noData(context),
                              e.description ?? StringUtils.noData(context)),
                        )
                        .toList(),
                    textId: "activity_reward",
                  );
                }
                return SizedBox(
                  height: size.height * .2,
                  child: Center(
                    child: Image.asset(
                      SKImages.loadingGIF,
                      width: 100,
                    ),
                  ),
                );
              },
            ),
            // 15.height,
            // Container(
            //   height: size.height * .5,
            //   child: ExpandableTable(

            //     headerHeight: 50,
            //     firstHeaderCell: ExpandableTableCell(
            //       child: Text('Simple\nTable'),
            //     ),
            //     rows: [
            //       ExpandableTableRow(
            //         firstCell: ExpandableTableCell(child: Text("huh")),
            //         cells: [
            //           ExpandableTableCell(child: Text("eh")),
            //         ],
            //       ),
            //     ],
            //     headers: [
            //       ExpandableTableHeader(
            //         width: 50,
            //         cell: ExpandableTableCell(child: Text("whut")),
            //       )
            //     ],
            //   ),
            // ),
            15.height,
            Query(
              options: QueryOptions(document: gql(InfoQL.myComputerSkill)),
              builder: (result, {fetchMore, refetch}) {
                if (result.data?['myComputerSkills'] != null) {
                  List<ComputerSkillInfoModel> computerSkill =
                      (result.data?['myComputerSkills'] as List)
                          .map((e) => ComputerSkillInfoModel.fromMap(e))
                          .toList();
                  return CustomUserDataTable(
                    //TODO editData
                    editData: EditDataModel(
                      fields: [],
                      mutation: '',
                    ),
                    //!
                    children: computerSkill
                        .map((e) => buildComputerRow(
                              theme,
                              e.name ?? StringUtils.noData(context),
                              e.skill,
                              e.isCertificated,
                            ))
                        .toList(),
                    textId: "computer_skill",
                    divider: <int, TableColumnWidth>{
                      0: FixedColumnWidth(size.width * .45),
                      1: FixedColumnWidth(size.width * .2),
                      2: const FlexColumnWidth(),
                    },
                  );
                }

                return SizedBox(
                  height: size.height * .2,
                  child: Center(
                    child: Image.asset(
                      SKImages.loadingGIF,
                      width: 100,
                    ),
                  ),
                );
              },
            ),
            15.height,
            Query(
              options: QueryOptions(
                document: gql(InfoQL.myEnrollment),
              ),
              builder: (result, {fetchMore, refetch}) {
                if (result.data?['myCourseEnrollments'] != null) {
                  List<CourseEnrollmentModel> enrollment =
                      (result.data?['myCourseEnrollments'] as List)
                          .map((e) => CourseEnrollmentModel.fromMap(e))
                          .toList();
                  return CustomUserDataTable(
                    //TODO editData
                    editData: EditDataModel(
                      fields: [],
                      mutation: '',
                    ),
                    //!
                    children: enrollment
                        .map(
                          (e) => buildCourseEnrollRow(
                            theme,
                            e.organization ?? StringUtils.noData(context),
                            e.subject ?? StringUtils.noData(context),
                            e.certificate,
                            formatDateTime(e.startAt, e.endAt),
                          ),
                        )
                        .toList(),
                    textId: "course_enroll",
                    //TODO fix the sizing
                    divider: const <int, TableColumnWidth>{
                      0: FlexColumnWidth(),
                      1: FlexColumnWidth(),
                      2: FlexColumnWidth(),
                      3: FlexColumnWidth(),
                    },
                  );
                }
                return SizedBox(
                  height: size.height * .2,
                  child: Center(
                    child: Image.asset(
                      SKImages.loadingGIF,
                      width: 100,
                    ),
                  ),
                );
              },
            ),
            15.height,
            Query(
              options: QueryOptions(
                document: gql(InfoQL.myEducation),
              ),
              builder: (result, {fetchMore, refetch}) {
                if (result.data?['myEducations'] != null) {
                  List<EducationModel> education =
                      (result.data?['myEducations'] as List)
                          .map((e) => EducationModel.fromMap(e))
                          .toList();
                  return CustomUserDataTable(
                    //TODO editData
                    editData: EditDataModel(
                      fields: [],
                      mutation: '',
                    ),
                    //!
                    children: education
                        .map((e) => buildEducationRow(
                            theme,
                            e.school ?? StringUtils.noData(context),
                            e.degree.name,
                            e.occupation ?? StringUtils.noData(context),
                            e.mark ?? StringUtils.noData(context),
                            formatDateTime(e.startAt, e.endAt)))
                        .toList(),
                    textId: "education",
                    //TODO fix the sizing
                    divider: const <int, TableColumnWidth>{
                      0: FlexColumnWidth(),
                      1: FlexColumnWidth(),
                      2: FlexColumnWidth(),
                      3: FlexColumnWidth(),
                      4: FlexColumnWidth(),
                    },
                  );
                }
                return SizedBox(
                  height: size.height * .2,
                  child: Center(
                    child: Image.asset(
                      SKImages.loadingGIF,
                      width: 100,
                    ),
                  ),
                );
              },
            ),
            15.height,
            Query(
              options: QueryOptions(document: gql(InfoQL.myLanguageSkill)),
              builder: (result, {fetchMore, refetch}) {
                if (result.data?['myForeignLanguages'] != null) {
                  List<LanguageSklillModel> educationList =
                      (result.data?['myForeignLanguages'] as List)
                          .map((e) => LanguageSklillModel.fromMap(e))
                          .toList();
                  return CustomUserDataTable(
                    //TODO editData
                    editData: EditDataModel(
                      fields: [],
                      mutation: '',
                    ),
                    //!
                    children: educationList
                        .map((e) => buildLanguageRow(
                              theme,
                              e.name ?? StringUtils.noData(context),
                              e.mark,
                              e.listeningSkill,
                              e.speakingSkill,
                              e.writingSkill,
                            ))
                        .toList(),
                    textId: "language_skills",
                    divider: <int, TableColumnWidth>{
                      0: const FlexColumnWidth(),
                      1: const FlexColumnWidth(),
                      2: FixedColumnWidth(size.width * .15),
                      4: FixedColumnWidth(size.width * .15),
                      5: FixedColumnWidth(size.width * .15),
                    },
                  );
                }
                return SizedBox(
                  height: size.height * .2,
                  child: Center(
                    child: Image.asset(
                      SKImages.loadingGIF,
                      width: 100,
                    ),
                  ),
                );
              },
            ),
            15.height,
            Query(
              options: QueryOptions(
                document: gql(InfoQL.myCertificate),
              ),
              builder: (result, {fetchMore, refetch}) {
                if (result.data?['myProfessionalCertifies'] != null) {
                  List<MyCertificateModel> professionList =
                      (result.data?['myProfessionalCertifies'] as List)
                          .map((e) => MyCertificateModel.fromMap(e))
                          .toList();
                  return CustomUserDataTable(
                    //TODO editData
                    editData: EditDataModel(
                      fields: [],
                      mutation: '',
                    ),
                    //!
                    children: professionList
                        .map((e) => buildProfessionRow(
                              theme,
                              e.name ?? StringUtils.noData(context),
                              e.certifiedDate,
                              e.certificationEndDate,
                            ))
                        .toList(),
                    textId: "profession",
                    divider: <int, TableColumnWidth>{
                      0: FixedColumnWidth(size.width * .3),
                      1: const FlexColumnWidth(),
                      2: const FlexColumnWidth(),
                    },
                  );
                }

                return SizedBox(
                  height: size.height * .2,
                  child: Center(
                    child: Image.asset(
                      SKImages.loadingGIF,
                      width: 100,
                    ),
                  ),
                );
              },
            ),
            15.height,
            Query(
              options: QueryOptions(document: gql(InfoQL.myWorkPlaces)),
              builder: (result, {fetchMore, refetch}) {
                if (result.data?['myWorkPractices'] != null) {
                  List<WorkPlacesModel> workplaceList =
                      (result.data?['myWorkPractices'] as List)
                          .map((e) => WorkPlacesModel.fromMap(e))
                          .toList();
                  return CustomUserDataTable(
                    //TODO editData
                    editData: EditDataModel(
                      fields: [],
                      mutation: '',
                    ),
                    //!
                    children: workplaceList
                        .map((e) => buildExpRow(
                              theme,
                              e.company,
                              e.doneWork ?? StringUtils.noData(context),
                              e.joinDate,
                              e.position ?? StringUtils.noData(context),
                              e.resignationDate,
                              e.resignationReason ??
                                  StringUtils.noData(context),
                              e.salary.toString(),
                            ))
                        .toList(),
                    textId: "experience",
                    //TODO make it fit inside the screen
                    divider: const <int, TableColumnWidth>{
                      0: FlexColumnWidth(),
                      1: FlexColumnWidth(),
                      2: FlexColumnWidth(),
                      3: FlexColumnWidth(),
                      4: FlexColumnWidth(),
                      5: FlexColumnWidth(),
                      6: FlexColumnWidth(),
                    },
                  );
                }
                return SizedBox(
                  height: size.height * .2,
                  child: Center(
                    child: Image.asset(
                      SKImages.loadingGIF,
                      width: 100,
                    ),
                  ),
                );
              },
            ),
            15.height
            //TODO make this table more flexable
            // Container(height: size.height * .5, child: _buildExpandableTable()),
          ],
        ).paddingSymmetric(horizontal: size.width * .05),
      ),
    );
  }

  TableRow buildActivityRow(
      ThemeData theme, String firstCell, String secondCell, String thirdCell) {
    return TableRow(
      children: <Widget>[
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            firstCell,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            secondCell,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            thirdCell,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall,
          ).paddingAll(5),
        ),
      ],
    );
  }

  TableRow buildComputerRow(
      ThemeData theme, String firstCell, String secondCell, bool thirdCell) {
    return TableRow(
      children: <Widget>[
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            firstCell,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            StringUtils.translate(context, "skill_${secondCell.toLowerCase()}"),
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
        TableCell(
            verticalAlignment: TableCellVerticalAlignment.middle,
            child: Checkbox(
              value: thirdCell,
              onChanged: (value) {},
              shape: RoundedRectangleBorder(
                borderRadius: radius(100),
              ),
              visualDensity: VisualDensity.comfortable,
            )),
      ],
    );
  }

  TableRow buildCourseEnrollRow(ThemeData theme, String firstCell,
      String secondCell, String thirdCell, String forthCell) {
    return TableRow(
      children: <Widget>[
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            firstCell,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            secondCell,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            thirdCell,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            forthCell,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingSymmetric(horizontal: 10, vertical: 5),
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
          child: ObscureWidget(
            child: Text(
              rowData,
              textAlign: TextAlign.center,
            ).paddingAll(5),
          ),
        ),
      ],
    );
  }

  TableRow buildEducationRow(
    ThemeData theme,
    String firstCell,
    String secondCell,
    String thirdCell,
    String forthCell,
    String fifthCell,
  ) {
    return TableRow(
      children: <Widget>[
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            firstCell,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            secondCell,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            StringUtils.translate(context, thirdCell),
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            StringUtils.translate(context, forthCell),
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            fifthCell.toLowerCase(),
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
      ],
    );
  }

  TableRow buildLanguageRow(
    ThemeData theme,
    String firstCell,
    String secondCell,
    String thirdCell,
    String forthCell,
    String fifthCell,
  ) {
    return TableRow(
      children: <Widget>[
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            firstCell,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            secondCell,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            StringUtils.translate(context, "skill_${thirdCell.toLowerCase()}"),
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            StringUtils.translate(context, "skill_${forthCell.toLowerCase()}"),
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            StringUtils.translate(context, "skill_${fifthCell.toLowerCase()}"),
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
      ],
    );
  }

  TableRow buildProfessionRow(
    ThemeData theme,
    String firstCell,
    String secondCell,
    String thirdCell,
  ) {
    return TableRow(
      children: <Widget>[
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            firstCell,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            secondCell,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            thirdCell,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
      ],
    );
  }

  TableRow buildExpRow(
    ThemeData theme,
    String firstCell,
    String secondCell,
    String thirdCell,
    String forthCell,
    String fifthCell,
    String sixthCell,
    String seventhCell,
  ) {
    return TableRow(
      children: <Widget>[
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            firstCell,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            secondCell,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            StringUtils.translate(context, thirdCell),
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            StringUtils.translate(context, forthCell),
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            fifthCell,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            sixthCell,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(
            seventhCell,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ).paddingAll(5),
        ),
      ],
    );
  }

  String checkUserDriver(EssentailInfoModel user) {
    List<String> driverClasses = [];
    if (user.driverLicenceA) {
      driverClasses.add("A");
    }
    if (user.driverLicenceB) {
      driverClasses.add("B");
    }
    if (user.driverLicenceC) {
      driverClasses.add("C");
    }
    if (user.driverLicenceD) {
      driverClasses.add("D");
    }
    if (user.driverLicenceE) {
      driverClasses.add("E");
    }
    if (user.driverLicenceM) {
      driverClasses.add("M");
    }
    String result = driverClasses.join(", ");
    return result;
  }

  String formatDateTime(String first, String last) {
    List<String> temp1 = first.split("-");
    String temp3 = temp1[0].substring(2, 4);
    temp1.remove(temp1[0]);
    List<String> return1 = [temp3, ...temp1];
    List<String> temp2 = last.split("-");
    String temp4 = temp2[0].substring(2, 4);
    temp2.remove(temp2[0]);
    List<String> return2 = [temp4, ...temp2];

    return '${return1.join("/")} - ${return2.join("/")}';
  }

  static const int columnsCount = 20;
  static const int subColumnsCount = 2;
  static const int rowsCount = 6;
  static const int subRowsCount = 3;
  static const int totalColumns = columnsCount + subColumnsCount;

  List<ExpandableTableRow> _generateRows(int quantity, {int depth = 0}) {
    bool generateLegendRow = (depth == 0 || depth == 2);
    return List.generate(
      quantity,
      (rowIndex) => ExpandableTableRow(
        firstCell: _buildFirstRowCell(),
        children: ((rowIndex == 3 || rowIndex == 2) && depth < 3)
            ? _generateRows(subRowsCount, depth: depth + 1)
            : null,
        cells: !(generateLegendRow && (rowIndex == 3 || rowIndex == 2))
            ? List<ExpandableTableCell>.generate(
                totalColumns,
                (columnIndex) => _buildCell('Cell $rowIndex:$columnIndex'),
              )
            : null,
        legend: generateLegendRow && (rowIndex == 3 || rowIndex == 2)
            ? const DefaultCellCard(
                child: Align(
                  alignment: FractionalOffset.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.only(left: 24.0),
                    child: Text(
                      'This is row legend',
                    ),
                  ),
                ),
              )
            : null,
      ),
    );
  }

  _buildCell(String content, {CellBuilder? builder}) {
    return ExpandableTableCell(
      child: builder != null
          ? null
          : DefaultCellCard(
              child: Center(
                child: Text(
                  content,
                ),
              ),
            ),
      builder: builder,
    );
  }

  ExpandableTable _buildExpandableTable() {
    //Creation header
    List<ExpandableTableHeader> subHeader = List.generate(
      subColumnsCount,
      (index) => ExpandableTableHeader(
        cell: _buildCell('Sub Column $index'),
      ),
    );

    //Creation header
    List<ExpandableTableHeader> headers = List.generate(
      columnsCount,
      (index) => ExpandableTableHeader(
          cell: _buildCell(
              '${index == 1 ? 'Expandable\nColumn' : 'Column'} $index'),
          children: index == 1 ? subHeader : null),
    );

    return ExpandableTable(
      firstHeaderCell: _buildCell('Expandable\nTable'),
      rows: _generateRows(rowsCount),
      headers: headers,
      defaultsRowHeight: 60,
      defaultsColumnWidth: 150,
      firstColumnWidth: 250,
      scrollShadowColor: Colors.blue,
    );
  }

  ExpandableTableCell _buildFirstRowCell() {
    return ExpandableTableCell(
      builder: (context, details) => DefaultCellCard(
        child: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: Row(
            children: [
              SizedBox(
                width: 24 * details.row!.address.length.toDouble(),
                child: details.row?.children != null
                    ? Align(
                        alignment: Alignment.centerRight,
                        child: AnimatedRotation(
                          duration: const Duration(milliseconds: 500),
                          turns:
                              details.row?.childrenExpanded == true ? 0.25 : 0,
                          child: const Icon(
                            Icons.keyboard_arrow_right,
                            color: Colors.white,
                          ),
                        ),
                      )
                    : null,
              ),
              Text(
                '${details.row!.address.length > 1 ? details.row!.address.skip(1).map((e) => 'Sub ').join() : ''}Row ${details.row!.address.last}',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AppCustomScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
      };
}

class DefaultCellCard extends StatelessWidget {
  final Widget child;

  const DefaultCellCard({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.amber,
      margin: const EdgeInsets.all(1),
      child: child,
    );
  }
}
