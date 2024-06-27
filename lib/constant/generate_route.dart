import 'package:flutter/material.dart';
import 'package:kgb/constant/config.dart';
import 'package:kgb/utils/form_input_model.dart';
import 'package:kgb/utils/form_page.dart';
import '../screens/export.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final args = settings.arguments;
    switch (settings.name) {
      case AppRoutes.home:
        return CustomPageRoute(
          child: const AppFrameHome(),
          settings: settings,
        );
      case AppRoutes.login:
        return CustomPageRoute(
          child: const LoginPageFrame(),
          settings: settings,
        );

      case AppRoutes.formPage:
        if (args is List<FormInputModel>) {
          return CustomPageRoute(
            child: FormPage(
              fields: args,
            ),
            settings: settings,
          );
        }
        return _errorRoute(settings.name, settings);

      // case AppRoutes.signUp:
      //   return CustomPageRoute(
      //     child: const SignUp(),
      //     settings: settings,
      //   );

      // case AppRoutes.term:
      //   return CustomPageRoute(
      //     child: const TermCondition(),
      //     settings: settings,
      //   );

      // case AppRoutes.payment:
      //   return CustomPageRoute(
      //     child: const PaymentView(),
      //     settings: settings,
      //   );

      // case AppRoutes.paymentStatic:
      //   return CustomPageRoute(
      //     child: const BankStaticView(),
      //     settings: settings,
      //   );

      // case AppRoutes.forum:
      //   return CustomPageRoute(
      //     child: const ForumView(),
      //     settings: settings,
      //   );

      // case AppRoutes.createForum:
      //   if (args is Map) {
      //     return BottomPageRouter(
      //       child: AddPostScreen(
      //         state: args["state"],
      //         body: args["body"] ?? "",
      //         id: args["id"] ?? "",
      //         title: args["title"] ?? "",
      //         callback: args["callback"],
      //       ),
      //       settings: settings,
      //     );
      //   }
      //   return _errorRoute("No Type", settings);

      // case AppRoutes.lessonList:
      //   if (args is String) {
      //     return CustomPageRoute(
      //       child: LessonVideoList(lessonID: args),
      //       settings: settings,
      //     );
      //   }
      //   return _errorRoute("No Lesson ID", settings);

      // case AppRoutes.comment:
      //   if (args is ForumsModel) {
      //     return CustomPageRoute(
      //       child: CommentScreen(
      //         post: args,
      //       ),
      //       settings: settings,
      //     );
      //   }
      //   return _errorRoute("No Post", settings);

      // case NoteBookView.route:
      //   if (args is Map) {
      //     return CustomPageRoute(
      //       child: const NoteBookView(),
      //       settings: settings,
      //     );
      //   }
      //   return _errorRoute("no arguments delcared", settings);

      default:
        return _errorRoute(settings.name, settings);
    }
  }

  static Route<dynamic> _errorRoute(name, settings) {
    return CustomPageRoute(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
        ),
        body: Center(
          child: Text(
            'No route defined for $name',
          ),
        ),
      ),
      settings: settings,
    );
  }
}

class BottomPageRouter extends PageRouteBuilder {
  final Widget child;

  BottomPageRouter({
    required this.child,
    RouteSettings? settings,
  }) : super(
          pageBuilder: (context, animation, secondaryAnimation) => child,
          settings: settings,
        );

  @override
  bool get opaque => false;

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    const begin = Offset(0.0, 1.0);
    const end = Offset.zero;
    const curve = Curves.ease;

    var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

    return SlideTransition(
      position: animation.drive(tween),
      child: child,
    );
  }
}

class CustomPageRoute extends PageRouteBuilder {
  final Widget child;

  CustomPageRoute({
    required this.child,
    RouteSettings? settings,
  }) : super(
          pageBuilder: (context, animation, secondaryAnimation) => child,
          settings: settings,
        );

  @override
  bool get opaque => false;

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    const begin = Offset(1.0, 0.0);
    const end = Offset.zero;
    const curve = Curves.ease;

    var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

    return SlideTransition(
      position: animation.drive(tween),
      child: child,
    );
  }
}
