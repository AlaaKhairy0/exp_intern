// ignore_for_file: non_constant_identifier_names

part of 'app_theme.dart';

class AppColors {
  static const Color mainColor = Color(0xff1FA397);
  static const Color mainColorOpacity = Color(0xffE4F2F0);
  static Color inactive = const Color(0xFFB6B6B6);
  static Color secondaryColor = const Color(0xffCDDE22);
  static Color secondaryColorOpacity = const Color(0xffAC9CB7);
  static Color dashItemColor = const Color(0xffCDDE22);
  static Color grey = const Color(0xffd4d4d4);
  static Color opacity_1 = const Color(0xffad9cb8);
  static Color cardColor = const Color(0xffdcd5e1);
  static Color cardColor2 = const Color(0xffC6CB97);
  static Color cardColor3 = const Color(0xffE5E5E5);
  static Color cardColor4 = const Color(0xff8a9d2a);
  static Color videoColor = const Color(0xff959090);
  static Color cardback = const Color(0xff006D7B);
  static Color bluecolor = const Color(0XFF2196f3);
  static Color containerColor = const Color(0XFF1FA397);
  static Color backMain = const Color(0XFF1BBCAE);
  static Color cancelledColor = const Color(0XFFb5b5b5);
  static Color textBlack = const Color(0XFF505050);
  static Color textBox = const Color(0XFFE9E9E9);
  static Color backgroundCard = const Color(0xff167784);

  static statusColor({required dynamic statusCode}) {
    switch (statusCode.toString()) {
      case '100000009': // Ticket: closed tickets
      case '0': // Visit: opened visits
      case '1': // Visit: Start visits, Individual Request: New
      case '5': // Visit: Reparation visits
      case '9': // Visit: Refund is under way
      case '13': // Visit: arrived visits
      case '14': // Visit: Arrive to Deliver
        return AppColors.cardColor2;
      case '100000000': // Ticket: opened tickets // Individual Request: Approved
      case '100000014': // Ticket: opened tickets
      case '2': // Visit: closed visits
        return cardColor4;
      case '7': // Visit: Not Finished - Internal Problem
      case '8': // Visit: تم رد المبلغ
      case '3': // Visit: Finished - Customer not reply/found
      case '6': // Visit: finished - wrong location
      case '10': // Visit: Finished - no woman found
      case '11': // Visit: Finished - refuses to receive
        return AppColors.red;
      case '4': // Visit: Postponded
      case '12': // Visit: تم الغاء الزيارة المجانية
      case '16': // Visit: Canceled-RefusedContract
      case '100000001': // Individual Request: Canceled
        return AppColors.cancelledColor;
      default:
        return AppColors.red;
    }
  }

  static Color headerColor = const Color(0xffBDD6E6);
  static Color rateColor = const Color(0xffE9F2FB);
  static Color green = const Color(0xff059452);
  static Color bkScreen = const Color(0xFFF6F6F6);
  static Color fillColorBackGround = const Color(0xffcdc6d2).withOpacity(.2);
  static Color fillColor = const Color(0xffcdc6d2).withOpacity(.2);
  static Color fillColorBorder = const Color(0xffBFBFBF);
  static Color fillColorShadow = const Color(0xff00000030);
  static Color fillColorSelect = const Color(0xffE2E2E2);
  static Color unSelectedDayColor = const Color(0xffE399BF);
  static Color promotionBackground = const Color(0xffffdff0);
  static Color unSelectedDayFontColor = const Color(0xff929497);
  static Color amber = const Color(0xffFFC446);
  static Color amberr = const Color(0xffCDDE22);
  static Color black = Colors.black;
  static Color white = Colors.white;
  static Color red = const Color(0xffff0000);
  static Color type3 = const Color(0xffFCEDED);
  static Color serviceColor = const Color(0xffF5F5F5);

  static Color colorSelectedVisit = Colors.red;
  static Color rateStarColor = const Color(0xff000000);
  static Color invalidPoint = const Color(0xfff49989);
  static Color cardClo = const Color(0xffE5E5E560);
  static Color cardBorder = const Color(0xffBFBFBF);
  static Color checked = const Color(0xffc0d941);
  static Color ratedStarColor = const Color(0xffffd06a);
  static Color colorTableBgone = const Color(0xfff3f3f3);
  static Color colorbgEvaluation = const Color(0xfff2f2f2);
  static Color opacity_5 = const Color.fromRGBO(255, 255, 255, 0.2);
  static Color kGrey2Color = const Color(0xffDBDBDB);
  static Color kUnselecttabColor = const Color(0xff747474);
  static Color kGreyColor = const Color(0xff707070);
  static Color kGreyColor3 = const Color(0xff4A4A4);
  //////////////////////////////////////////
  static Color KblackColor = Colors.black;
  static Color KblacktextColor = const Color(0xff2D2D2D);
  static Color KblackgreyColor = const Color(0xff474343);
  static Color KshadowColor = const Color(0xff000029);
  static Color KbuttonColor = const Color(0xfff9b320);
  static Color KwhiteColor = Colors.white;
  static Color KintroColor = const Color(0xffF6F6F6);
  static Color KgroundColor = const Color(0xffE2E2E2);
  static Color Kintroslidercolor = const Color(0xff261C1C);
  static Color Knotificationcolor = const Color(0xffD4D4D4);

  static Color KCirclecolor = const Color(0xffDBDBDB);
  static Color Ktrashcolor = const Color(0xffB4C3C3);
  static Color KChoosecolor = const Color(0xffDFDFDF);
  static Color Kgreencolor = const Color(0xff379F44);
  static Color Kselectedcolor = const Color(0xff5cc978);
  static Color Kshadowcolor = const Color(0xff000029);
  static Color KselectGeencolor = const Color(0xff37C080);
  static Color KsanadAmr = const Color(0xffDED122);
  static Color Kredcolor = Colors.red;
}
