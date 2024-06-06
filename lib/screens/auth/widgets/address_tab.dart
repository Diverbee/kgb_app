import 'package:flutter/material.dart';
import 'package:flutter_toggle_tab/flutter_toggle_tab.dart';
import 'package:kgb/constant/config.dart';

class AddressTabSelector extends StatefulWidget {
  const AddressTabSelector({
    super.key,
  });

  @override
  State<AddressTabSelector> createState() => _AddressTabSelectorState();
}

class _AddressTabSelectorState extends State<AddressTabSelector> {
  int _tabIconIndexSelected = 0;

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    Size size = MediaQuery.of(context).size;

    return FlutterToggleTab(
      width: size.width * .2,
      borderRadius: 15,
      selectedIndex: _tabIconIndexSelected,
      selectedTextStyle: theme.textTheme.titleSmall,
      unSelectedTextStyle: theme.textTheme.labelMedium!.copyWith(
        color: theme.disabledColor,
      ),
      labels: [
        "${AddressStatus.parents.name}_text",
        "${AddressStatus.rent.name}_text",
        "${AddressStatus.self.name}_text",
      ],
      selectedLabelIndex: (index) {
        setState(() {
          _tabIconIndexSelected = index;
        });
      },
    );

    // return Column(
    //   children: widget.values
    //       .map(
    //         (e) => RadioListTile<AddressStatus>(
    //           contentPadding: EdgeInsets.zero,
    //           visualDensity: VisualDensity.compact,
    //           dense: true,
    //           title: Text(e.toString()),
    //           value: e,
    //           groupValue: _character,
    //           onChanged: (AddressStatus? value) {
    //             setState(() {
    //               _character = value;
    //             });
    //           },
    //           activeColor: theme.colorScheme.secondary,
    //         ),
    //       )
    //       .toList(),
    // );
  }
}
