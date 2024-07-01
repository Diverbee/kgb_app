import 'package:flutter/material.dart';

class FormInputModel {
  final String label;
  final String hint;
  final TextInputType? type;
  final String dataName;
  final bool image;
  final Function()? callback;
  final String? Function(String?)? validationCallback;
  final IconData icon;

  FormInputModel({
    required this.label,
    required this.hint,
    required this.dataName,
    this.type,
    this.image = false,
    this.callback,
    this.validationCallback,
    this.icon = Icons.add,
  });
}
