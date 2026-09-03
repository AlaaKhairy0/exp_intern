import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:flutter/material.dart';

class CustomHorizontalSelector extends StatefulWidget {
  final String title;
  final List<String> items;
  final ValueChanged<String> onSelected;

  const CustomHorizontalSelector({
    super.key,
    required this.title,
    required this.items,
    required this.onSelected,
  });

  @override
  State<CustomHorizontalSelector> createState() =>
      _CustomHorizontalSelectorState();
}

class _CustomHorizontalSelectorState extends State<CustomHorizontalSelector> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 6,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.title,
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,

          ),
        ),

        SizedBox(
          height: context.heightPct(.04),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: widget.items.length,
            separatorBuilder: (context, index) =>  context.horizontalSpace(8),
            itemBuilder: (context, index) {
              final isSelected = _selectedIndex == index;

              return GestureDetector(
                onTap: () {
                  if (_selectedIndex != index) {
                    setState(() {
                      _selectedIndex = index;
                    });
                    widget.onSelected(widget.items[index]);
                  }
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? context.colors.primary
                        : context.colors.tertiary.withOpacity(.4),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    widget.items[index],
                    style: context.textTheme.bodySmall?.copyWith(
                      color: isSelected
                          ? context.colors.onPrimary
                          : context.colors.onSurface,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        context.verticalSpace(6)
      ],
    );
  }
}
