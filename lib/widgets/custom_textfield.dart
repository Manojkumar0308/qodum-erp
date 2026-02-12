import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController controller;
  final String? hintText;
  final Widget? prefix;
  final Widget? suffix;
  final TextInputType? keyboardType;
  final bool obscureText;
  final bool isEmailField;
  final bool isPhone;
  final String? Function(String?)? validator;
  final bool showError; // New parameter to control error visibility
  final Color? color;
  final Function(String)? onChanged;
  final FocusNode? focusNode;
  final bool readOnly;
  final int? maxLines;
  final VoidCallback? onTap;
  final double vertical;

  const CustomTextField({
    super.key,
    required this.controller,
    this.hintText,
    this.prefix,
    this.suffix,
    this.keyboardType,
    this.obscureText = false,
    this.isEmailField = false,
    this.isPhone = false,
    this.validator,
    this.showError = false,
    this.color,
    this.onChanged,
    this.focusNode,
    this.readOnly = false,
    this.maxLines = 1,
    this.onTap,
    this.vertical = 0.0,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    // Validate only when showError is true
    final errorText = widget.showError
        ? widget.validator?.call(widget.controller.text)
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          onTap: widget.onTap,
          child: Container(
            constraints: BoxConstraints(
              minHeight: 45,
              maxHeight: widget.maxLines == null
                  ? double.infinity
                  : 45.0 * widget.maxLines!,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: 14,
              vertical: widget.vertical,
            ),
            decoration: BoxDecoration(
              color: widget.color ?? Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
              border: errorText != null
                  ? Border.all(color: Colors.red, width: 1)
                  : null,
            ),
            alignment: Alignment.center,
            child: Row(
              children: [
                if (widget.prefix != null) widget.prefix!,
                if (widget.prefix != null) const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    // Changed to TextField (not TextFormField)
                    focusNode: widget.focusNode,
                    cursorWidth: 1,
                    cursorColor: AppColors.textPrimary,
                    controller: widget.controller,
                    keyboardType: widget.keyboardType,
                    obscureText: widget.obscureText,
                    onChanged: widget.onChanged,
                    readOnly: widget.readOnly,
                    style: const TextStyle(fontSize: 13),
                    decoration: InputDecoration(
                      hintText: widget.hintText,
                      hintStyle: const TextStyle(color: Colors.grey),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                    maxLines: widget.maxLines,
                    onTap: widget.onTap,
                  ),
                ),
                if (widget.isEmailField)
                  ValueListenableBuilder(
                    valueListenable: widget.controller,
                    builder: (context, value, child) {
                      bool showCheck = widget.controller.text.contains(".com");
                      return AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        child: showCheck
                            ? const Icon(
                                Icons.check_circle_outline,
                                size: 20,
                                key: ValueKey("check"),
                                color: Colors.green,
                              )
                            : const SizedBox(key: ValueKey("empty")),
                      );
                    },
                  ),

                if (widget.isPhone)
                  ValueListenableBuilder(
                    valueListenable: widget.controller,
                    builder: (context, value, child) {
                      bool showCheck = widget.controller.text.length == 10;
                      return AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        child: showCheck
                            ? const Icon(
                                Icons.check_circle,
                                size: 20,
                                key: ValueKey("check"),
                                color: Colors.green,
                              )
                            : const SizedBox(key: ValueKey("empty")),
                      );
                    },
                  ),
                if (widget.suffix != null) widget.suffix!,
              ],
            ),
          ),
        ),
        // Show error text only when showError is true
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(left: 8.0, top: 4.0),
            child: Text(
              errorText,
              style: const TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
      ],
    );
  }
}
