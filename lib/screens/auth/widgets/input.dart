import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';

class LoginInputWithValidtor extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final String hintText;
  final IconData icon;
  final bool obstract;
  final bool done;
  final Function? onDone;
  final bool canBeUnobstract;
  final TextInputType? inputType;
  final String? Function(String?)? validationCallback;
  const LoginInputWithValidtor({
    super.key,
    required this.label,
    required this.hintText,
    required this.icon,
    required this.controller,
    this.obstract = false,
    this.done = false,
    this.canBeUnobstract = false,
    this.onDone,
    this.validationCallback,
    this.inputType = TextInputType.text,
  });

  @override
  State<LoginInputWithValidtor> createState() => _LoginInputWithValidtorState();
}

class _LoginInputWithValidtorState extends State<LoginInputWithValidtor> {
  bool passwordType = false;
  FocusNode inputFocusNode = FocusNode();
  @override
  void initState() {
    super.initState();
    setState(() {
      passwordType = widget.obstract;
    });
    inputFocusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return TextFormField(
      focusNode: inputFocusNode,
      cursorColor: theme.colorScheme.primary,
      style: theme.textTheme.titleMedium,
      // controller: widget.controller,
      keyboardType: widget.inputType,
      decoration: InputDecoration(
        labelText: widget.label,
        labelStyle: theme.textTheme.titleMedium,
        hintStyle: TextStyle(
          color: theme.disabledColor,
        ),
        hintText: widget.hintText,
        suffixIcon: widget.canBeUnobstract
            ? IconButton(
                onPressed: () {
                  setState(() {
                    passwordType = !passwordType;
                  });
                },
                icon: Icon(
                  passwordType ? Icons.visibility_off : Icons.visibility,
                  color: inputFocusNode.hasFocus
                      ? theme.colorScheme.secondary
                      : theme.colorScheme.primary,
                ),
              )
            : null,
        prefixIcon: Icon(
          widget.icon,
          color: theme.colorScheme.onSecondary,
        ),
        errorStyle: TextStyle(
          color: theme.colorScheme.error,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            width: 1.5,
            color: theme.disabledColor,
          ),
          borderRadius: radius(15),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(width: 1.5, color: theme.colorScheme.primary),
          borderRadius: radius(15),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(width: 1.5, color: theme.colorScheme.error),
          borderRadius: radius(15),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(width: 1.5, color: theme.colorScheme.error),
          borderRadius: radius(15),
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
      ),
      textInputAction:
          widget.done ? TextInputAction.done : TextInputAction.next,
      onFieldSubmitted:
          widget.onDone != null ? (value) => widget.onDone!() : null,
      obscureText: widget.obstract
          ? passwordType
              ? true
              : false
          : false,
      validator: widget.validationCallback,
    );
  }
}
