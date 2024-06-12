import 'package:flutter/material.dart';
import 'package:kgb/screens/auth/login.dart';
import 'package:kgb/screens/auth/register.dart';
import 'package:kgb/screens/frame/background/basic_background.dart';

class LoginPageFrame extends StatefulWidget {
  const LoginPageFrame({super.key});

  @override
  State<LoginPageFrame> createState() => _LoginPageFrameState();
}

enum LoginPageOption {
  login,
  register,
}

class _LoginPageFrameState extends State<LoginPageFrame> {
  LoginPageOption currentPageType = LoginPageOption.login;

  void togglePage() {
    setState(() {
      if (currentPageType == LoginPageOption.login) {
        currentPageType = LoginPageOption.register;
      } else {
        currentPageType = LoginPageOption.login;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) {
          return;
        } else {
          Navigator.pop(context, false);
        }
      },
      child: Scaffold(
        // TODO check the register page
        // resizeToAvoidBottomInset: LoginPageOption.login == currentPageType,
        appBar: AppBar(
          surfaceTintColor: Colors.transparent,
        ),
        body: SafeArea(
          child: BasicBackground(
            child: buildPageForm(),
          ),
        ),
      ),
    );
  }

  Widget buildPageForm() {
    switch (currentPageType) {
      case LoginPageOption.login:
        return LoginPageWidget(
          pageSwitcher: togglePage,
        );
      case LoginPageOption.register:
        return RegisterPageWidget(
          pageSwitcher: togglePage,
        );
      default:
        // TODO create fallback
        return Column();
    }
  }
}
