import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:flutter/material.dart';

class DrawerItemTile extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final Color? textColor;

  const DrawerItemTile({
    super.key,
    required this.title,
    required this.onTap,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 24),
      title: Text(
        title,
        textAlign: TextAlign.start,
        style: context.textTheme.titleSmall?.copyWith(
          color: textColor ?? Theme.of(context).colorScheme.onSurface,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
    );
  }
}
