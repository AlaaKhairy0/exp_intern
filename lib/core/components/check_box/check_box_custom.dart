import 'package:flutter/material.dart';

class CustomCheckbox extends StatefulWidget {
  final Widget? label;
   bool? value;
  final ValueChanged<bool?>? onChanged;
  final TextStyle? labelStyle;

  CustomCheckbox({super.key, this.label, this.value, this.onChanged, this.labelStyle});

  @override
  State<CustomCheckbox> createState() => _CustomCheckboxState();
}

class _CustomCheckboxState extends State<CustomCheckbox> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        widget.onChanged!(!widget.value!);
        setState(() {
          widget.value = !widget.value!;
        });
      },
      child:
      Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[

          SizedBox(
            height: 14,
            child: Checkbox(
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                value: widget.value,
                onChanged: (val) {
                  setState(() {
                    widget.value = val;
                    widget.onChanged!(val);
                  });
                },
                activeColor: Theme.of(context).primaryColor),
          ),
          widget.label!
        ],
      ),
    );
  }
}
