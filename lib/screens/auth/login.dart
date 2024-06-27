import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:kgb/api/auth_ql.dart';
import 'package:kgb/constant/config.dart';
import 'package:kgb/provider/auth_provider.dart';
import 'package:provider/provider.dart';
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
      TextEditingController(text: "admin@test.com");
  final TextEditingController passwordTextController =
      TextEditingController(text: "password");
  final formKey = GlobalKey<FormState>();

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
        Mutation(
          options: MutationOptions(
            document: gql(AuthQL.login),
            fetchPolicy: FetchPolicy.networkOnly,
            onCompleted: (data) async {
              if (data?["login"] != null) {
                if (data!["login"]["success"]) {
                  setValue("token", data["login"]["token"]);
                  bool updateUser =
                      await context.read<AuthProvider>().updateUserData();
                  if (context.mounted) {
                    if (updateUser) {
                      Navigator.pop(context, true);
                      toast(
                        StringUtils.translate(context, "success_login"),
                        bgColor: theme.colorScheme.secondary,
                        textColor: theme.colorScheme.onSecondary,
                      );
                    } else {
                      removeKey("token");
                      toast(
                        StringUtils.translate(context, "error_login"),
                        bgColor: theme.colorScheme.secondary,
                        textColor: theme.colorScheme.onSecondary,
                      );
                    }
                  }
                } else {
                  toast(
                    data["login"]["errors"]["password"],
                    bgColor: theme.colorScheme.secondary,
                    textColor: theme.colorScheme.onSecondary,
                  );
                }
              }
            },
          ),
          builder: (runMutation, result) {
            return Form(
              key: formKey,
              child: Column(
                children: [
                  LoginInputWithValidtor(
                    label: StringUtils.translate(context, "email"),
                    hintText: StringUtils.translate(context, "email_hint"),
                    icon: CupertinoIcons.person,
                    controller: userTextController,
                    validationCallback: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return StringUtils.translate(
                            context, "error_empty_email");
                      }
                      if (!RegExp(ValidatorRegex.email)
                          .hasMatch(value.trim())) {
                        return StringUtils.translate(context, "error_email");
                      }
                      return null;
                    },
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
                    onDone: () {
                      if (formKey.currentState!.validate()) {
                        runMutation({
                          "email": userTextController.text,
                          "password": passwordTextController.text,
                        });
                      }
                    },
                    validationCallback: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return StringUtils.translate(
                            context, "error_empty_password");
                      }
                      return null;
                    },
                  ),
                  20.height,
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          runMutation({
                            "email": userTextController.text,
                            "password": passwordTextController.text,
                          });
                        }
                      },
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
                ],
              ),
            );
          },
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

  @override
  void dispose() {
    userTextController.dispose();
    passwordTextController.dispose();
    super.dispose();
  }
}
