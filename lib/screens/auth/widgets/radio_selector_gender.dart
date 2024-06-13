import 'package:flutter/material.dart';
import 'package:kgb/utils/text_translate_util.dart';

class RadioSelectorGender extends StatefulWidget {
  const RadioSelectorGender({
    super.key,
    required this.callback,
  });

  final Function(String) callback;

  @override
  State<RadioSelectorGender> createState() => _RadioSelectorGenderState();
}

enum Gender { male, female }

class _RadioSelectorGenderState extends State<RadioSelectorGender> {
  Gender? _character;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: Gender.values
          .map((e) => ListTile(
                title: Text(StringUtils.translate(context, e.name)),
                contentPadding: EdgeInsets.zero,
                dense: true,
                visualDensity: VisualDensity.compact,
                leading: Radio<Gender>(
                  value: e,
                  groupValue: _character,
                  onChanged: (Gender? value) {
                    if (value != null) {
                      String gender = value.name.toUpperCase();
                      widget.callback(gender);
                    }
                    setState(() {
                      _character = value;
                    });
                  },
                ),
              ))
          .toList(),
    );
  }
}
