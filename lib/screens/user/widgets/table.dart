import 'package:flutter/material.dart';
import 'package:kgb/utils/text_translate_util.dart';
import 'package:nb_utils/nb_utils.dart';

class CustomUserDataTable extends StatefulWidget {
  const CustomUserDataTable({
    super.key,
    required this.children,
    required this.textId,
    this.divider,
  });
  final List<TableRow> children;
  final String textId;
  final Map<int, TableColumnWidth>? divider;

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
            width: double.infinity,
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
}
