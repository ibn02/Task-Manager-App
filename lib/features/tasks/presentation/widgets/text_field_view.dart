import 'package:flutter/material.dart';
import 'package:task_manager_app/core/theme/app_colors.dart';

class TextFieldView extends StatefulWidget {
  const TextFieldView({
    super.key,
    this.label = 'Email',
    this.hint = 'name@example.com',
    this.controller,
    this.onChanged,
    this.validator,
    this.keyboardType = TextInputType.emailAddress,
    this.isPassword = false,
    this.autofocus = false,
    this.onSubmitted,
    this.textDirection = TextDirection.ltr,
  });

  final String label;
  final String hint;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final TextInputType keyboardType;
  final bool isPassword;
  final bool autofocus;
  final ValueChanged<String>? onSubmitted;
  final TextDirection? textDirection;

  @override
  State<TextFieldView> createState() => _TextFieldViewState();
}

class _TextFieldViewState extends State<TextFieldView> {
  bool _obscure = true;


  static const _valueStyle = TextStyle(
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
    fontSize: 15,
    height: 20 / 15,
    color: AppColors.textColor,
  );

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: color, width: 1),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          widget.label,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w600,
            fontSize: 13,
            height: 17 / 13,
            color: AppColors.textColor,
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: widget.controller,
          onChanged: widget.onChanged,
          validator: widget.validator,
          autofocus: widget.autofocus,
          onFieldSubmitted: widget.onSubmitted,
          keyboardType: widget.isPassword
              ? TextInputType.visiblePassword
              : widget.keyboardType,
          obscureText: widget.isPassword && _obscure,
          enableSuggestions: !widget.isPassword,
          textDirection: widget.textDirection,
          autocorrect: false,
          style: _valueStyle,
          // بدون ارتفاع ثابت عشان رسالة الخطأ تظهر تحت الحقل
          decoration: InputDecoration(
            hintText: widget.hint,
            hintTextDirection: widget.textDirection,
            hintStyle: _valueStyle.copyWith(color: AppColors.hintColor),
            filled: true,
            fillColor: Colors.white,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 17,
            ),
            enabledBorder: _border(AppColors.borderColor),
            focusedBorder: _border(AppColors.purpleColor),
            errorBorder: _border(AppColors.redColor),
            focusedErrorBorder: _border(AppColors.redColor),
            errorStyle: const TextStyle(fontSize: 13, color: AppColors.redColor),
            suffixIconConstraints: const BoxConstraints(
              minWidth: 48,
              minHeight: 48,
            ),
            suffixIcon: widget.isPassword
                ? IconButton(
                    onPressed: () => setState(() => _obscure = !_obscure),
                    icon: Icon(
                      _obscure
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      size: 20,
                      color: AppColors.hintColor,
                    ),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
