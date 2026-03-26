import 'package:flutter/material.dart';

class TextFormController {
  final TextEditingController textController;
  final GlobalKey<FormState> formKey;
  final FocusNode focusNode;

  TextFormController({
    TextEditingController? textController,
    GlobalKey<FormState>? formKey,
    FocusNode? focusNode,
  }) : textController = textController ?? TextEditingController(),
       formKey = formKey ?? GlobalKey<FormState>(),
       focusNode = focusNode ?? FocusNode();

  bool validate() => formKey.currentState?.validate() ?? false;

  String get text => textController.text;

  void delayedRequestFocus(BuildContext context) {
    Future.delayed(const Duration(milliseconds: 150), () {
      if (context.mounted) {
        FocusScope.of(context).requestFocus(focusNode);
      }
    });
  }

  void dispose() {
    focusNode.dispose();
  }
}
