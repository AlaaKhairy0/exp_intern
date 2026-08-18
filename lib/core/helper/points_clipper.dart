import 'package:flutter/material.dart';


class PointsClipper extends CustomClipper<Path> {
  bool isCollapsed = false;

  PointsClipper(this.isCollapsed);

  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height);
    double x = 0;
    double y = size.height;
    double increment = isCollapsed?size.width / 55:size.width / 20;

    while (x < size.width) {
      x += increment;
      y = (y == size.height) ? size.height * .965 : size.height;
      path.lineTo(x, y);
    }
    path.lineTo(size.width, 0.0);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper oldClipper) {
    return oldClipper != this;
  }
}
  // @override
  // void paint(Canvas canvas, Size size) {
  //
  //
  //
  //   Path path_0 = Path();
  //   path_0.moveTo(size.width*0.9032229,size.height*0.9999931);
  //   path_0.lineTo(size.width*0.03459666,size.height*0.9999931);
  //   path_0.lineTo(size.width*0.03459666,size.height*0.9945699);
  //   path_0.lineTo(0,size.height*0.9519893);
  //   path_0.lineTo(size.width*0.03459666,size.height*0.9094087);
  //   path_0.lineTo(size.width*0.03459666,size.height*0.8913497);
  //   path_0.lineTo(0,size.height*0.8487553);
  //   path_0.lineTo(size.width*0.03459666,size.height*0.8061679);
  //   path_0.lineTo(size.width*0.03459666,size.height*0.7881088);
  //   path_0.lineTo(0,size.height*0.7455214);
  //   path_0.lineTo(size.width*0.03459666,size.height*0.7029408);
  //   path_0.lineTo(size.width*0.03459666,size.height*0.6848748);
  //   path_0.lineTo(0,size.height*0.6422874);
  //   path_0.lineTo(size.width*0.03459666,size.height*0.5997068);
  //   path_0.lineTo(size.width*0.03459666,size.height*0.5816409);
  //   path_0.lineTo(0,size.height*0.5390534);
  //   path_0.lineTo(size.width*0.03459666,size.height*0.4964660);
  //   path_0.lineTo(size.width*0.03459666,size.height*0.4784000);
  //   path_0.lineTo(0,size.height*0.4358194);
  //   path_0.lineTo(size.width*0.03459666,size.height*0.3932389);
  //   path_0.lineTo(size.width*0.03459666,size.height*0.3751729);
  //   path_0.lineTo(0,size.height*0.3325855);
  //   path_0.lineTo(size.width*0.03459666,size.height*0.2900049);
  //   path_0.lineTo(size.width*0.03459666,size.height*0.2719389);
  //   path_0.lineTo(0,size.height*0.2293515);
  //   path_0.lineTo(size.width*0.03459666,size.height*0.1867640);
  //   path_0.lineTo(size.width*0.03459666,size.height*0.1686981);
  //   path_0.lineTo(0,size.height*0.1261175);
  //   // path_0.lineTo(size.width*0.03459666,size.height*0.08353693);
  //   // path_0.lineTo(size.width*0.03459666,size.height*0.06547099);
  //   path_0.lineTo(0,size.height*0.02288353);
  //   path_0.lineTo(size.width*0.01859026,0);
  //   path_0.lineTo(size.width*0.9032229,0);
  //   // path_0.arcToPoint(Offset(size.width*0.9999968,size.height*0.2064680),radius: Radius.elliptical(size.width*0.09669324, size.height*0.2062959),rotation: 0 ,largeArc: false,clockwise: true);
  //   // path_0.lineTo(size.width*0.9999968,size.height*0.7935252);
  //   // path_0.arcToPoint(Offset(size.width*0.9032229,size.height*0.9999931),radius: Radius.elliptical(size.width*0.09669646, size.height*0.2063028),rotation: 0 ,largeArc: false,clockwise: true);
  //   path_0.close();
  //
  //   // Paint paint_0_fill = Paint()..style=PaintingStyle.fill;
  //   // paint_0_fill.color = Color(0xff4c2563).withOpacity(1.0);
  //   // canvas.drawPath(path_0,paint_0_fill);
  //
  //     return path_0;
  // }

  // @override
  // bool shouldRepaint(covariant CustomPainter oldDelegate) {
  //   return true;
  // }
//   @override
//   bool shouldReclip(CustomClipper old) {
//     return old != this;
//   }
// }
