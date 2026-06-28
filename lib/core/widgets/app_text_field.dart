import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.labelText,
    this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.textInputAction,
    this.validator,
    this.onChanged,
    this.onTap,
    this.maxLines = 1,
    this.maxLength,
    this.readOnly = false,
    this.enabled = true,
    this.obscureText = false,
    this.autofocus = false,
    this.expands = false,
    this.inputFormatters,
    this.keyboardType = TextInputType.text,
    this.textCapitalization = TextCapitalization.sentences,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;

  final String? labelText;
  final String? hintText;

  final Widget? prefixIcon;
  final Widget? suffixIcon;

  final TextInputType keyboardType;
  final TextInputAction? textInputAction;

  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;

  final int maxLines;
  final int? maxLength;

  final bool readOnly;
  final bool enabled;
  final bool obscureText;
  final bool autofocus;
  final bool expands;

  final List<TextInputFormatter>? inputFormatters;

  final TextCapitalization textCapitalization;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return TextFormField(
      controller: controller,
      focusNode: focusNode,

      keyboardType: keyboardType,
      textInputAction: textInputAction,

      validator: validator,
      onChanged: onChanged,
      onTap: onTap,

      autofocus: autofocus,
      readOnly: readOnly,
      enabled: enabled,
      obscureText: obscureText,

      maxLines: obscureText ? 1 : maxLines,
      maxLength: maxLength,

      expands: expands,

      inputFormatters: inputFormatters,

      textCapitalization: textCapitalization,

      cursorColor: theme.colorScheme.primary,

      onTapOutside: (_) {
        FocusScope.of(context).unfocus();
      },

      style: theme.textTheme.bodyLarge,

      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,

        alignLabelWithHint: maxLines > 1,

        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,

        counter: const SizedBox.shrink(),
      ),
    );
  }
}