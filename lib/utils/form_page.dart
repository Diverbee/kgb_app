import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:kgb/utils/form_input_model.dart';
import 'package:kgb/utils/text_translate_util.dart';
import 'package:nb_utils/nb_utils.dart';

class FormPage extends StatefulWidget {
  const FormPage({
    super.key,
    required this.fields,
    required this.mutation,
  });
  final List<FormInputModel> fields;
  final String mutation;

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();
  Map<String, dynamic> sendData = {};
  List<Widget> listOfWidgets = [];

  void setFieldDatas(String fieldName, String fieldData) {
    sendData[fieldName] = fieldData;
  }

  @override
  void initState() {
    super.initState();
    setState(() {
      listOfWidgets = widget.fields
          .map(
            (e) => DataInput(
              label: e.label,
              hintText: e.hint,
              icon: e.icon,
              dataHead: e.dataName,
              onDone: e.callback,
              validationCallback: e.validationCallback,
              inputType: e.type,
              onSaved: setFieldDatas,
            ),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(),
      body: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        canPop: false,
        onPopInvoked: (didPop) {
          if (didPop) {
            return;
          } else {
            Navigator.pop(context, false);
          }
        },
        child: SingleChildScrollView(
          child: Column(
            children: [
              ...listOfWidgets,
              10.height,
              Mutation(
                options: MutationOptions(
                  document: gql(widget.mutation),
                  onCompleted: (data) {
                    print(data);
                    if (data?['createActivityReward'] != null) {
                      if (data!['createActivityReward']["success"]) {
                        toast(
                          data['createActivityReward']['message'],
                          bgColor: theme.colorScheme.secondary,
                          textColor: theme.colorScheme.onSecondary,
                        );
                        Navigator.pop(context, true);
                      } else {}
                    }
                  },
                ),
                builder: (runMutation, result) {
                  return ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _formKey.currentState!.save();
                        runMutation(sendData);
                      }
                    },
                    child: Text(
                      StringUtils.translate(context, 'submit'),
                    ),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}

class DataInput extends StatefulWidget {
  final String label;
  final String hintText;
  final String dataHead;
  final IconData icon;
  final TextInputType? inputType;
  final bool done;
  final String? Function(String?)? validationCallback;
  final Function()? onDone;
  final Function(String, String) onSaved;

  const DataInput({
    super.key,
    required this.label,
    required this.hintText,
    required this.icon,
    required this.dataHead,
    this.validationCallback,
    this.inputType = TextInputType.text,
    this.done = false,
    this.onDone,
    required this.onSaved,
  });

  @override
  State<DataInput> createState() => _DataInputState();
}

class _DataInputState extends State<DataInput> {
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return TextFormField(
      cursorColor: theme.colorScheme.primary,
      style: theme.textTheme.titleMedium,
      keyboardType: widget.inputType,
      decoration: InputDecoration(
        labelText: widget.label,
        labelStyle: theme.textTheme.titleMedium,
        hintStyle: TextStyle(
          color: theme.disabledColor,
        ),
        hintText: StringUtils.translate(context, widget.hintText),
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
      validator: widget.validationCallback,
      onEditingComplete: () => widget.onDone,
      onSaved: (newValue) {
        if (newValue != null) {
          widget.onSaved(widget.dataHead, newValue);
        }
      },
    ).paddingSymmetric(
        vertical: 10, horizontal: MediaQuery.of(context).size.width * .05);
  }
}
