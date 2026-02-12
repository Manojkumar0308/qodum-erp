import 'package:flutter/material.dart';

class CustomCheckBox extends StatefulWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;

  const CustomCheckBox({super.key, required this.value, this.onChanged});

  @override
  State<CustomCheckBox> createState() => _CustomCheckBoxState();
}

class _CustomCheckBoxState extends State<CustomCheckBox> {
  late bool isChecked;

  @override
  void initState() {
    isChecked = widget.value;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() => isChecked = !isChecked);
        widget.onChanged?.call(isChecked);
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        height: 16,
        width: 16,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            width: 0.9,
            color: isChecked ? Colors.blue : Colors.grey,
          ),
          color: isChecked ? Colors.blue : Colors.transparent,
        ),
        child: isChecked
            ? Icon(Icons.check, size: 14, color: Colors.white)
            : null,
      ),
    );
  }
}
