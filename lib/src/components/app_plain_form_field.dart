import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../tokens/design_tokens.dart';

class AppPlainFormField extends StatelessWidget {
  const AppPlainFormField({
    super.key,
    required this.controller,
    this.autofocus = false,
    this.hintText,
    this.style,
    this.hintStyle,
    this.maxLength,
    this.maxLines,
    this.minLines,
    this.multiline = false,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.validator,
    this.textAlign = TextAlign.start,
  });

  final TextEditingController controller;
  final bool autofocus;
  final String? hintText;
  final TextStyle? style;
  final TextStyle? hintStyle;
  final int? maxLength;
  final int? maxLines;
  final int? minLines;
  final bool multiline;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final FormFieldValidator<String>? validator;
  final TextAlign textAlign;

  static const InputDecorationTheme _plainTheme = InputDecorationTheme(
    filled: false,
    fillColor: Colors.transparent,
    border: InputBorder.none,
    enabledBorder: InputBorder.none,
    focusedBorder: InputBorder.none,
    errorBorder: InputBorder.none,
    focusedErrorBorder: InputBorder.none,
    disabledBorder: InputBorder.none,
    isDense: true,
    contentPadding: EdgeInsets.zero,
  );

  @override
  Widget build(BuildContext context) {
    final baseStyle =
        style ?? AppDesignTypography.displayB2(AppDesignTokens.textTitle);
    final baseHint = hintStyle ??
        AppDesignTypography.displayB2(AppDesignTokens.textPlaceholder);

    final decoration = InputDecoration(
      hintText: hintText,
      hintStyle: baseHint,
    ).applyDefaults(_plainTheme);

    return TextFormField(
      controller: controller,
      autofocus: autofocus,
      style: baseStyle,
      textAlign: textAlign,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      maxLines: multiline ? null : (maxLines ?? 1),
      minLines: multiline ? 1 : minLines,
      inputFormatters: inputFormatters,
      maxLength: maxLength,
      buildCounter: (
        context, {
        required currentLength,
        required isFocused,
        maxLength,
      }) =>
          const SizedBox.shrink(),
      decoration: decoration,
      validator: validator,
    );
  }
}
