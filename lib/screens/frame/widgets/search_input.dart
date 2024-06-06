import 'package:flutter/material.dart';
import 'package:kgb/utils/text_translate_util.dart';
import 'package:nb_utils/nb_utils.dart';

class SearchInputWiget extends StatelessWidget {
  const SearchInputWiget({super.key});

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);

    return TextField(
      cursorColor: theme.colorScheme.primary,
      textAlignVertical: TextAlignVertical.center,
      scrollPadding: EdgeInsets.zero,
      style: theme.textTheme.labelLarge,
      expands: false,
      decoration: InputDecoration(
        fillColor: Colors.grey.shade300,
        filled: true,
        labelStyle: theme.textTheme.displaySmall,
        hintStyle: theme.textTheme.bodyMedium!.copyWith(
          color: theme.colorScheme.onSecondary.withOpacity(.3),
        ),
        hintText: StringUtils.translate(context, "search"),
        contentPadding: const EdgeInsets.symmetric(horizontal: 13),
        suffixIcon: IconButton(
          onPressed: () {},
          icon: Icon(
            Icons.search,
            color: theme.colorScheme.onSecondary,
          ),
        ),
        errorStyle: const TextStyle(
          color: Colors.orange,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          gapPadding: 0,
          borderRadius: radius(18),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: radius(18),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: radius(18),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: radius(18),
        ),
      ),
      textInputAction: TextInputAction.done,
      obscureText: false,
    ).paddingSymmetric(vertical: 8).paddingRight(20);
  }
}
