import 'package:flutter/material.dart';
import 'package:kgb/constant/config.dart';
import 'package:nb_utils/nb_utils.dart';

class UserDataBox extends StatelessWidget {
  const UserDataBox({
    super.key,
    required this.firstName,
    required this.lastName,
    required this.pro,
    required this.sex,
    required this.avatar,
  });
  final String firstName;
  final String lastName;
  final String pro;
  final String sex;
  final String? avatar;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    ThemeData theme = Theme.of(context);
    return Container(
      decoration: boxDecorationWithRoundedCorners(
        backgroundColor: theme.disabledColor.withOpacity(.1),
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
            child: AspectRatio(
              aspectRatio: 1 / 1,
              // child: Image.network("${ConnectionConfig.mediaUrl}$avatar"),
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
                  "$firstName $lastName",
                  // TODO full user name here
                  style: theme.textTheme.titleLarge!.copyWith(
                    overflow: TextOverflow.fade,
                  ),
                ),
                Text(
                  // TODO Profession here
                  pro,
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
                      sex,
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
    );
  }
}
