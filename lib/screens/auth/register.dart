import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kgb/screens/auth/widgets/input.dart';
import './widgets/radio_selector_gender.dart';
import 'package:kgb/utils/text_translate_util.dart';
import 'package:nb_utils/nb_utils.dart';

class RegisterPageWidget extends StatefulWidget {
  final Function() pageSwitcher;

  const RegisterPageWidget({
    super.key,
    required this.pageSwitcher,
  });

  @override
  State<RegisterPageWidget> createState() => _RegisterPageWidgetState();
}

class _RegisterPageWidgetState extends State<RegisterPageWidget> {
  final TextEditingController firstName = TextEditingController();
  final TextEditingController lastName = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController password2 = TextEditingController();
  String gender = '';

  void updateGenderData(String changeValue) {
    gender = changeValue;
    print(gender);
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    ThemeData theme = Theme.of(context);
    return Column(
      children: [
        Container(
          alignment: Alignment.center,
          height: size.height * .08,
          child: Text(
            StringUtils.translate(context, "looking_for_job"),
            style: theme.textTheme.titleLarge,
          ),
        ),
        20.height,
        LoginInputWithValidtor(
          label: StringUtils.translate(context, "first_name"),
          hintText: StringUtils.translate(context, "first_name_hint"),
          icon: CupertinoIcons.person,
          controller: firstName,
        ),
        20.height,
        LoginInputWithValidtor(
          label: StringUtils.translate(context, "last_name"),
          hintText: StringUtils.translate(context, "last_name_hint"),
          icon: CupertinoIcons.person,
          controller: lastName,
        ),
        5.height,
        RadioSelectorGender(
          callback: updateGenderData,
        ),
        5.height,
        // TODO phone validator korean and mongolia
        LoginInputWithValidtor(
          label: StringUtils.translate(context, "phone"),
          hintText: StringUtils.translate(context, "phone_hint"),
          icon: CupertinoIcons.lock,
          controller: phone,
          inputType: TextInputType.phone,
        ),
        20.height,
        // TODO password validator
        LoginInputWithValidtor(
          label: StringUtils.translate(context, "password"),
          hintText: StringUtils.translate(context, "password_hint"),
          icon: CupertinoIcons.lock,
          controller: password,
          obstract: true,
        ),
        20.height,
        // TODO password check
        LoginInputWithValidtor(
          label: StringUtils.translate(context, "password_2"),
          hintText: StringUtils.translate(context, "password_2_hint"),
          icon: CupertinoIcons.lock,
          controller: password2,
          done: true,
          obstract: true,
        ),
        20.height,
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.colorScheme.primary,
              shape: RoundedRectangleBorder(
                borderRadius: radius(15),
                side: BorderSide(
                  color: theme.colorScheme.secondary,
                  width: 1,
                ),
              ),
            ),
            child: Text(
              StringUtils.translate(context, 'register'),
              style: theme.textTheme.titleMedium!.copyWith(
                color: theme.colorScheme.background,
              ),
            ),
          ),
        ),
        20.height,
        Center(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                StringUtils.translate(context, "has_user"),
                style: theme.textTheme.bodyMedium,
              ),
              10.width,
              GestureDetector(
                onTap: () => widget.pageSwitcher(),
                child: Text(
                  StringUtils.translate(context, "login"),
                  style: TextStyle(color: theme.colorScheme.primary),
                ),
              ),
            ],
          ),
        ),
        50.height,
      ],
    ).paddingSymmetric(horizontal: size.width * .1);
  }
}

          // // TODO register number validation
          // LoginInputWithValidtor(
          //   label: StringUtils.translate(context, "rd"),
          //   hintText: StringUtils.translate(context, "rd_hint"),
          //   icon: CupertinoIcons.person,
          //   controller: userTextController,
          //   inputType: TextInputType.text,
          // ),
          // 20.height,
          // // TODO phone validator korean and mongolia
          // LoginInputWithValidtor(
          //   label: StringUtils.translate(context, "phone_2"),
          //   hintText: StringUtils.translate(context, "phone_2_hint"),
          //   icon: CupertinoIcons.lock,
          //   controller: userTextController,
          //   inputType: TextInputType.phone,
          //   validationCallback: (value) {
          //     if (value == null || value.trim().isEmpty) {
          //       return StringUtils.translate(context, 'phone_missing');
          //     }
          //     // TODO create function that check theme number korean and mongolia
          //     // if (value.length < 8) {
          //     //   return 'Утасны дугаар багадаа 8 оронтой байх ёстой';
          //     // }
          //     // if (value.length > 8) {
          //     //   return 'Утасны дугаар ихдээ 8 оронтой байх ёстой';
          //     // }
          //     // if (!RegExp(ValidatorRegex.phone).hasMatch(value.trim())) {
          //     //   return 'Утасны дугаар буруу байна';
          //     // }
          //     return null;
          //   },
          // ),
          // 20.height,
          // // TODO boolean
          // LoginInputWithValidtor(
          //   label: StringUtils.translate(context, "married"),
          //   hintText: StringUtils.translate(context, "married_hint"),
          //   icon: CupertinoIcons.person,
          //   controller: userTextController,
          // ),
          // 20.height,
          // LoginInputWithValidtor(
          //   label: StringUtils.translate(context, "address"),
          //   hintText: StringUtils.translate(context, "address_hint"),
          //   icon: CupertinoIcons.lock,
          //   controller: userTextController,
          // ),
          // 20.height,
          // // TODO radio choice
          // SizedBox(
          //   width: double.infinity,
          //   child: Text(
          //     StringUtils.translate(context, "address_status"),
          //   ),
          // ),
          // 5.height,
          // AddressTabSelector(),
          // 20.height,
          // // TODO maybe silder
          // LoginInputWithValidtor(
          //   label: StringUtils.translate(context, "salary"),
          //   hintText: StringUtils.translate(context, "salary_hint"),
          //   icon: CupertinoIcons.lock,
          //   controller: userTextController,
          // ),
          // 20.height,
          // // TODO image upload
          // LoginInputWithValidtor(
          //   label: StringUtils.translate(context, "avatar"),
          //   hintText: StringUtils.translate(context, "avatar_hint"),
          //   icon: CupertinoIcons.lock,
          //   controller: userTextController,
          // ),
          // 20.height,
          // // TODO Date time selector
          // LoginInputWithValidtor(
          //   label: StringUtils.translate(context, "birth_date"),
          //   hintText: StringUtils.translate(context, "birth_date_hint"),
          //   icon: CupertinoIcons.lock,
          //   controller: userTextController,
          // ),
          // 20.height,
          // // TODO Radio choice
          // LoginInputWithValidtor(
          //   label: StringUtils.translate(context, "driver_licence"),
          //   hintText: StringUtils.translate(context, "driver_licence_hint"),
          //   icon: CupertinoIcons.lock,
          //   controller: userTextController,
          // ),
          // SizedBox(
          //   width: double.infinity,
          //   child: Text(
          //     StringUtils.translate(context, "driver_licence"),
          //   ),
          // ),
          // 5.height,
          // DriverRadioSelctor(),
          // 20.height,
          // // TODO bool
          // LoginInputWithValidtor(
          //   label: StringUtils.translate(context, "tax_book"),
          //   hintText: StringUtils.translate(context, "tax_book_hint"),
          //   icon: CupertinoIcons.lock,
          //   controller: userTextController,
          // ),
          // 20.height,
