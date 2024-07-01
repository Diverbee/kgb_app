import 'package:flutter/material.dart';
import 'package:kgb/constant/config.dart';
import 'package:kgb/utils/form_input_model.dart';
import 'package:kgb/utils/text_translate_util.dart';
import 'package:nb_utils/nb_utils.dart';

class CustomUserDataTable extends StatefulWidget {
  const CustomUserDataTable({
    super.key,
    required this.children,
    required this.textId,
    required this.editData,
    this.divider,
  });
  final List<TableRow> children;
  final String textId;
  final Map<int, TableColumnWidth>? divider;
  final EditDataModel editData;

  @override
  State<CustomUserDataTable> createState() => _CustomUserDataTableState();
}

class _CustomUserDataTableState extends State<CustomUserDataTable> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    ThemeData theme = Theme.of(context);
    return Container(
      clipBehavior: Clip.hardEdge,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: boxDecorationWithRoundedCorners(
        backgroundColor: theme.disabledColor.withOpacity(.1),
      ),
      child: Column(
        children: [
          SizedBox(
            // height: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () => solveCreate(context),
                  color: theme.colorScheme.onSecondary,
                  iconSize: 18,
                  icon: const Icon(Icons.edit),
                ),
              ],
            ),
          ),
          SizedBox(
            width: size.width,
            child: Text(
              StringUtils.translate(context, widget.textId),
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge!.copyWith(
                shadows: [
                  Shadow(
                    color: theme.colorScheme.onSecondary,
                    offset: const Offset(0, -5),
                  )
                ],
                color: Colors.transparent,
                decoration: TextDecoration.underline,
                decorationThickness: 2,
              ),
            ),
          ),
          20.height,
          SizedBox(
            child: Table(
              border: TableBorder(
                horizontalInside:
                    BorderSide(color: theme.disabledColor, width: 1),
                verticalInside:
                    BorderSide(color: theme.disabledColor, width: 1),
              ),
              columnWidths: widget.divider ??
                  <int, TableColumnWidth>{
                    0: FixedColumnWidth(size.width * .25),
                    1: FixedColumnWidth(size.width * .2),
                    2: const FlexColumnWidth(),
                  },
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              children: widget.children,
            ),
          ),
        ],
      ),
    );
  }

  void solveCreate(BuildContext context) async {
    await Navigator.pushNamed(
      context,
      AppRoutes.formPage,
      arguments: {
        "fields": widget.editData.fields,
        "mutation": widget.editData.mutation,
      },
    );
    setState(() {});
  }
}

class EditDataModel {
  final String mutation;
  final List<FormInputModel> fields;
  final bool edit;
  EditDataModel({
    required this.fields,
    required this.mutation,
    this.edit = false,
  });
}
