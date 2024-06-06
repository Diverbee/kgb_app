import 'package:flutter/material.dart';
import 'package:kgb/constant/config.dart';
import 'package:grouped_checkbox/grouped_checkbox.dart';

class DriverRadioSelctor extends StatefulWidget {
  const DriverRadioSelctor({
    super.key,
  });

  @override
  State<DriverRadioSelctor> createState() => _DriverRadioSelctorState();
}

class _DriverRadioSelctorState extends State<DriverRadioSelctor> {
  List<DriverLicence> _character = [];
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return GroupedCheckbox<DriverLicence>(
      itemList: DriverLicence.values,
      checkedItemList: _character,
      onChanged: (itemList) {
        if (itemList != null) {
          _character = [...itemList];
        } else {
          _character = [];
        }
      },
      orientation: CheckboxOrientation.wrap,
      itemWidgetBuilder: (item) => SizedBox(
        // width: size.width * .6,
        child: Text(item.name),
      ),
      visualDensity: VisualDensity.compact,
      wrapAlignment: WrapAlignment.start,
      wrapRunAlignment: WrapAlignment.start,
      checkColor: theme.colorScheme.secondary,
    );
  }
}
