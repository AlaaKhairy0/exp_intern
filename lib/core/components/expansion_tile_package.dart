import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExpansionTilePackage extends StatelessWidget {
  final Widget header;
  final List<Widget> body;
  final Function? onChange;
  final ExpansionTileController? expansionTileController;

  const ExpansionTilePackage(
      {Key? key, required this.header, required this.body, this.onChange , this.expansionTileController})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        controller: expansionTileController,
        onExpansionChanged: (result) {
          onChange!(result);
        },
        trailing: const SizedBox.shrink(),
        title: header,
        childrenPadding: const EdgeInsets.all(0),
        tilePadding: EdgeInsets.symmetric(
          horizontal: 0.sp,
        ),
        children: body,
      ),
    );
  }
}
