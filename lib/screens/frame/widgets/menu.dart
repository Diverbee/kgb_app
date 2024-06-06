import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:nb_utils/nb_utils.dart';
// import './widget/profile.dart';
import './menu_items.dart';

class HomeDrawerComponent extends StatefulWidget {
  final int selectedIndex;
  final void Function(int) ontap;
  const HomeDrawerComponent({
    super.key,
    required this.selectedIndex,
    required this.ontap,
  });

  @override
  State<HomeDrawerComponent> createState() => _HomeDrawerComponentState();
}

class _HomeDrawerComponentState extends State<HomeDrawerComponent> {
  List<SVDrawerModel> options = getDrawerOptions();
  String? version = "";
  bool hideOptions = true;
  int selectedListItem = 0;

  ScrollController _scrollController = ScrollController();
  bool _isAdVisible = true;
  final double _scrollThreshold = 100.0;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) => setVersion());
    _scrollController.addListener(_scrollListener);
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (_scrollController.offset > _scrollThreshold) {
      if (_isAdVisible) {
        setState(() {
          _isAdVisible = false;
        });
      }
    } else {
      if (!_isAdVisible) {
        setState(() {
          _isAdVisible = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        surfaceTintColor: theme.colorScheme.background,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () => finish(context),
            icon: const Icon(Icons.close),
            color: theme.colorScheme.primary,
          )
        ],
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                finish(context);
                widget.ontap(0);
              },
              child: Container(
                margin: const EdgeInsets.only(right: 20),
                child: Icon(
                  CupertinoIcons.home,
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                // TODO crate setting page naivagation
              },
              child: SizedBox(
                child: Icon(
                  Icons.settings,
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: _isAdVisible ? size.height * .05 : 0.0,
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: theme.colorScheme.primary,
                  ),
                  bottom: BorderSide(
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
              child: Container(),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: _isAdVisible ? size.height * .05 : 0.0,
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
              child: Container(),
            ),
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    border: Border(
                      right: BorderSide(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                  width: size.width * .4,
                  child: ListView.builder(
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      return ListTile(
                        onTap: () {
                          setState(() {
                            selectedListItem = index;
                          });
                        },
                        shape: selectedListItem == index
                            ? RoundedRectangleBorder(
                                side: BorderSide(
                                    color: theme.colorScheme.primary),
                                borderRadius: BorderRadius.circular(5),
                              )
                            : null,
                        titleTextStyle: theme.textTheme.titleMedium!.copyWith(
                          color: selectedListItem == index
                              ? theme.colorScheme.onSecondary
                              : theme.disabledColor,
                        ),
                        title: const Text("data"),
                        visualDensity: const VisualDensity(vertical: -4),
                      );
                    },
                  ),
                ),
                ListView.builder(
                  itemCount: 20,
                  controller: _scrollController,
                  itemBuilder: (context, index) {
                    return ListTile(
                      onTap: () {
                        // TODO implement the data
                      },
                      titleTextStyle: theme.textTheme.titleMedium!.copyWith(
                        color: theme.disabledColor,
                      ),
                      title: const Text("data"),
                      visualDensity: const VisualDensity(vertical: -3),
                    );
                  },
                ).expand(),
              ],
            ).expand(),
          ],
        ),
      ),
    );
  }

  // GestureDetector(
  //                     onTap: () {
  //                       print("hello");
  //                     },
  //                     child: Container(
  //                       width: double.infinity,
  //                       height: 40,
  //                       alignment: Alignment.centerLeft,
  //                       padding: const EdgeInsets.symmetric(horizontal: 10),
  //                       // decoration: BoxDecoration(
  //                       //   border: Border(
  //                       //     bottom: BorderSide(
  //                       //       color: theme.colorScheme.primary,
  //                       //     ),
  //                       //   ),
  //                       // ),
  //                       child: Row(
  //                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                         crossAxisAlignment: CrossAxisAlignment.center,
  //                         children: [
  //                           Text(
  //                             'text',
  //                             style: theme.textTheme.titleMedium!.copyWith(
  //                               color: theme.disabledColor,
  //                             ),
  //                           )
  //                         ],
  //                       ),
  //                     ),
  //                   );

  Future<void> setVersion() async {
    var packageinfo = await getPackageInfo();
    setState(() {
      version = packageinfo.versionName;
    });
  }
}

//  IconButton(
//               padding: EdgeInsets.zero,
//               onPressed: () {},
//               icon: const Icon(CupertinoIcons.home),
//             ),
//             IconButton(
//               padding: EdgeInsets.zero,
//               onPressed: () {},
//               icon: const Icon(CupertinoIcons.home),
//             ),
// Column(
//           children: [
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     // CircleAvatar(
//                     //   radius: 30,
//                     //   backgroundImage: const AssetImage(
//                     //     SKImages.profile,
//                     //   ),
//                     //   foregroundImage: NetworkImage(
//                     //     "${ConnectionConfig.mediaUrl}${user.photo}",
//                     //   ),
//                     // ),
//                     // Image.asset(
//                     //   "${ConnectionConfig.mediaUrl}${user.photo}",
//                     //   height: 62,
//                     //   width: 62,
//                     //   fit: BoxFit.cover,
//                     // ).cornerRadiusWithClipRRect(8),
//                     8.width,
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Text("hah", style: theme.textTheme.displaySmall),
//                         8.height,
//                         Text(
//                           "hahas",
//                           style: secondaryTextStyle(
//                             color: theme.colorScheme.onPrimary.withOpacity(.8),
//                             size: 15,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ],
//             ).paddingOnly(left: 16, right: 8, bottom: 20, top: 20),
//             20.height,
//             const Divider(indent: 16, endIndent: 16),
//             Column(
//               mainAxisSize: MainAxisSize.min,
//               children: options.map((e) {
//                 int index = options.indexOf(e);
//                 return SettingItemWidget(
//                   decoration: BoxDecoration(
//                     color: selectedIndex == index
//                         ? AppColors.lightpurple.withAlpha(30)
//                         : Colors.transparent,
//                   ),
//                   title: e.title.validate(),
//                   titleTextStyle: theme.textTheme.headlineSmall,
//                   // leading: Image.asset(
//                   //   e.image.validate(),
//                   //   height: 22,
//                   //   width: 22,
//                   //   fit: BoxFit.cover,
//                   //   color: theme.colorScheme.onPrimary,
//                   // ),
//                   onTap: () {
//                     finish(context);
//                     widget.ontap(index);
//                     // if (selectedIndex == 0) {
//                     //   finish(context);
//                     //   widget.ontap(index);
//                     // } else if (selectedIndex == 1) {
//                     //   finish(context);
//                     //   widget.ontap(index);
//                     // } else if (selectedIndex == 2) {
//                     //   finish(context);
//                     //   // const Profile().launch(context);
//                     // } else if (selectedIndex == 3) {
//                     //   // finish(context);
//                     //   // const Profile().launch(context);
//                     // } else if (selectedIndex == 5) {
//                     //   finish(context);
//                     //   // const Profile().launch(context);
//                     // } else if (selectedIndex == 4) {
//                     //   finish(context);
//                     //   // const Profile().launch(context);
//                     // } else if (selectedIndex == 6) {
//                     //   finish(context);
//                     //   // const Profile().launch(context);
//                     // } else if (selectedIndex == 7) {
//                     //   finish(context);
//                     //   // const Profile().launch(context);
//                     // }
//                   },
//                 );
//               }).toList(),
//             ).expand(),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.end,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 // if (user.phone == "99999999" && !hideOptions ||
//                 //     user.phone == "85858585" && !hideOptions)
//                 //   GestureDetector(
//                 //     onTap: () {
//                 //       UtilModals.warning(
//                 //         context,
//                 //         "Та хэрэглэгч устгахдаа итгэлтэй байна уу?",
//                 //         "Зөвшөөрсөнөөр хэрэглэгчийн мэдээллийг 72 цагийн дотор бүрэн устгах болно!",
//                 //         () {
//                 //           context.read<AuthProvider>().signout();
//                 //           Navigator.popUntil(
//                 //               context, ModalRoute.withName(AppRoutes.signIn));
//                 //         },
//                 //       );
//                 //     },
//                 //     child: Container(
//                 //       height: 50,
//                 //       width: 50,
//                 //       decoration: boxDecorationWithRoundedCorners(
//                 //         backgroundColor: theme.colorScheme.background,
//                 //         border: Border.all(
//                 //           color: theme.colorScheme.secondary,
//                 //         ),
//                 //       ),
//                 //       child: Icon(Icons.person_off_rounded,
//                 //           color: theme.colorScheme.onPrimary),
//                 //     ),
//                 //   ),
//                 // 15.width,
//                 // if (!hideOptions)
//                 //   GestureDetector(
//                 //     onTap: () {
//                 //       UtilModals.warning(
//                 //         context,
//                 //         "Та итгэлтэй байна уу?",
//                 //         "Та буцаж нэвтрэх нэр болон нууц үгээ хийж буцаж орох шаардлагатай болно!",
//                 //         () {
//                 //           context.read<AuthProvider>().signout();
//                 //           Navigator.popUntil(
//                 //               context, ModalRoute.withName(AppRoutes.signIn));
//                 //         },
//                 //       );
//                 //     },
//                 //     child: Container(
//                 //       height: 50,
//                 //       width: 50,
//                 //       decoration: boxDecorationWithRoundedCorners(
//                 //         backgroundColor: theme.colorScheme.background,
//                 //         border: Border.all(
//                 //           color: theme.colorScheme.secondary,
//                 //         ),
//                 //       ),
//                 //       child:
//                 //           Icon(Icons.logout, color: theme.colorScheme.onPrimary),
//                 //     ),
//                 //   ),
//                 IconButton(
//                   onPressed: () {
//                     setState(() {
//                       hideOptions = !hideOptions;
//                     });
//                   },
//                   icon: Icon(
//                     !hideOptions
//                         ? Icons.arrow_forward_ios_outlined
//                         : Icons.arrow_back_ios_new_outlined,
//                   ),
//                   color: theme.colorScheme.onPrimary,
//                 ),
//               ],
//             ).paddingRight(20),
//             5.height,
//             Divider(
//                 indent: 16, endIndent: 16, color: theme.colorScheme.onPrimary),
//             Text(version ?? "1.0.0", textAlign: TextAlign.center).paddingAll(8),
//           ],
//         ),
