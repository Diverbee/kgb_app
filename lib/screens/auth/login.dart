import 'package:flutter/material.dart';
import './widgets/input.dart';
import 'package:kgb/utils/text_translate_util.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:flutter/cupertino.dart';

class LoginPageWidget extends StatefulWidget {
  final Function() pageSwitcher;
  const LoginPageWidget({
    super.key,
    required this.pageSwitcher,
  });

  @override
  State<LoginPageWidget> createState() => _LoginPageWidgetState();
}

class _LoginPageWidgetState extends State<LoginPageWidget> {
  final TextEditingController userTextController =
      TextEditingController(text: "");
  final TextEditingController passwordTextController =
      TextEditingController(text: "");

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    ThemeData theme = Theme.of(context);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          alignment: Alignment.center,
          child: Text(
            StringUtils.translate(context, "looking_for_job"),
            style: theme.textTheme.titleLarge,
          ),
        ),
        20.height,
        LoginInputWithValidtor(
          label: StringUtils.translate(context, "email"),
          hintText: StringUtils.translate(context, "email_hint"),
          icon: CupertinoIcons.person,
          controller: userTextController,
        ),
        20.height,
        LoginInputWithValidtor(
          label: StringUtils.translate(context, "password"),
          hintText: StringUtils.translate(context, "password_hint"),
          icon: CupertinoIcons.lock,
          controller: passwordTextController,
          canBeUnobstract: true,
          obstract: true,
          done: true,
        ),
        20.height,
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.colorScheme.primary,
              shape: RoundedRectangleBorder(borderRadius: radius(15)),
            ),
            child: Text(
              StringUtils.translate(context, 'login'),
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
                StringUtils.translate(context, "has_no_user"),
                style: theme.textTheme.bodyMedium,
              ),
              10.width,
              GestureDetector(
                onTap: () => widget.pageSwitcher(),
                child: Text(
                  StringUtils.translate(context, "register"),
                  style: TextStyle(color: theme.colorScheme.primary),
                ),
              ),
            ],
          ),
        ),
      ],
    ).paddingSymmetric(horizontal: size.width * .1);
  }
}
