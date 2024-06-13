import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg_icons/flutter_svg_icons.dart';
import 'package:kgb/constant/config.dart';
import 'package:kgb/provider/auth_provider.dart';
import 'package:kgb/screens/frame/widgets/menu.dart';
import 'package:kgb/screens/home/home.dart';
import 'package:kgb/screens/user/user.dart';
import 'package:kgb/utils/text_translate_util.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import './widgets/search_input.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppFrameHome extends StatefulWidget {
  const AppFrameHome({super.key});

  @override
  State<AppFrameHome> createState() => _AppFrameHomeState();
}

class _AppFrameHomeState extends State<AppFrameHome> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _selectedIndex = 0;
  static const TextStyle optionStyle =
      TextStyle(fontSize: 30, fontWeight: FontWeight.bold);

  bool isPrevented = false;

  void togglePreventActions() {
    isPrevented = !isPrevented;
  }

  bool getPrevented() => isPrevented;

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    Size size = MediaQuery.of(context).size;
    bool loggedIn = context.read<AuthProvider>().loggedIn;

    List<Widget> widgetOptions = <Widget>[
      const HomeSection(),
      const Text(
        'Index 1: Business',
        style: optionStyle,
      ),
      UserInformationPage(
        prevent: togglePreventActions,
        getPrevention: getPrevented,
      ),
    ];

    void onItemTappedTarget(int index) async {
      if (isPrevented) {
        //TODO create modal with warning that excecute function that holded
      } else {
        switch (index) {
          case 0:
            setState(() {
              _selectedIndex = index;
            });
          case 1:
            _scaffoldKey.currentState!.openDrawer();
            break;
          case 2:
            if (loggedIn) {
              setState(() {
                _selectedIndex = 1;
              });
            } else {
              // TODO !!!!!!
              //! keep eye on this function
              bool login =
                  (await Navigator.pushNamed(context, AppRoutes.login) as bool);
              if (login) {
                setState(() {
                  _selectedIndex = 1;
                });
              } else {
                if (context.mounted) {
                  toast(
                    StringUtils.translate(context, "error_login_failed"),
                    bgColor: theme.colorScheme.secondary,
                    textColor: theme.colorScheme.onSecondary,
                  );
                }
              }
            }
          case 3:
            if (loggedIn) {
              setState(() {
                _selectedIndex = 2;
              });
            } else {
              // TODO !!!!!!
              //! keep eye on this function
              bool login =
                  (await Navigator.pushNamed(context, AppRoutes.login) as bool);
              if (login) {
                setState(() {
                  _selectedIndex = 2;
                });
              } else {
                if (context.mounted) {
                  toast(
                    StringUtils.translate(context, "error_login_failed"),
                    bgColor: theme.colorScheme.secondary,
                    textColor: theme.colorScheme.onSecondary,
                  );
                }
              }
            }
        }
      }
    }

    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        surfaceTintColor: theme.colorScheme.background,
        backgroundColor: theme.colorScheme.background,
        actions: [
          SizedBox(
            width: size.width * .3,
            child: Image.asset(
              SKImages.logo,
              fit: BoxFit.contain,
            ),
          ).paddingSymmetric(vertical: 10),
          const Expanded(
            child: SizedBox(
              child: SearchInputWiget(),
            ),
          ),
        ],
        automaticallyImplyLeading: false,
      ),
      drawer: HomeDrawerComponent(
        selectedIndex: 1,
        ontap: onItemTappedTarget,
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          // TODO Use diffrent icons
          BottomNavigationBarItem(
            icon: const SvgIcon(icon: SvgIconData(SKIcons.home)),
            label: StringUtils.translate(context, "menu_home"),
          ),
          BottomNavigationBarItem(
            icon: const SvgIcon(icon: SvgIconData(SKIcons.burgerMenu)),
            label: StringUtils.translate(context, "menu_burger"),
          ),
          BottomNavigationBarItem(
            icon: const SvgIcon(icon: SvgIconData(SKIcons.saved)),
            label: StringUtils.translate(context, "menu_saved"),
          ),
          BottomNavigationBarItem(
            icon: const Icon(CupertinoIcons.person),
            label: StringUtils.translate(context, "menu_user"),
          ),
        ],
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        enableFeedback: true,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        unselectedItemColor: theme.colorScheme.onBackground,
        onTap: onItemTappedTarget,
        selectedItemColor: theme.colorScheme.onBackground,
        selectedIconTheme: const IconThemeData(size: 22),
        unselectedIconTheme: const IconThemeData(size: 22),
        selectedLabelStyle: const TextStyle(height: 1.3, fontSize: 14),
        unselectedLabelStyle: const TextStyle(height: 1.3, fontSize: 14),
      ),
      body: widgetOptions.elementAt(_selectedIndex),
    );
  }
}

//  SafeArea(
//         child: Column(
//           children: [
//             ElevatedButton(
//               onPressed: () {
//                 context
//                     .read<AppLanguageProvider>()
//                     .changeLanguage(const Locale("en"));
//               },
//               child: Text('en'),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 context
//                     .read<AppLanguageProvider>()
//                     .changeLanguage(const Locale("ko"));
//               },
//               child: Text('ko'),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 context
//                     .read<AppLanguageProvider>()
//                     .changeLanguage(const Locale("mn"));
//               },
//               child: Text('mn'),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 context
//                     .read<AppLanguageProvider>()
//                     .changeLanguage(const Locale("ne"));
//               },
//               child: Text('ne'),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 context.read<ThemeProvider>().toggleTheme(context);
//               },
//               child: Text('theme'),
//             ),
//             Switch(
//               value: _value,
//               onChanged: (value) {
//                 setState(
//                   () {
//                     _value = value;
//                     // if (_value)
//                     //   MyApp.of(context)!.changeTheme(ThemeMode.dark);
//                     // else
//                     //   MyApp.of(context)!.changeTheme(ThemeMode.light);
//                   },
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
