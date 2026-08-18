// ignore_for_file: constant_identifier_names

import 'package:get/get_utils/get_utils.dart';

import '../utility/all_app_words.dart';
import '../utility/app_setting.dart';
import '../utility/reg_exp.dart';
import 'arabic_to_english_number.dart';
enum TextFieldValidatorType {
  Email,
  RegisterEmail,
  Password,
  ConfirmPassword,
  PhoneNumber,
  NormalText,
  Code,
  Number,
  Name,
  DisplayText,
  Optional,
  IdNumberSudia,
  IdNumberNotSaudia,
  nameWithOnlyOneSpace,
  IDNumber
}

validation(
    {required TextFieldValidatorType type,
      required String value,
      required String firstPasswordForConfirm}) {
  if (type == TextFieldValidatorType.PhoneNumber) {
    if (value.isEmpty) {
      return HourlyTR.field_required.tr;
    } else if (value.length != 10) {
      return HourlyTR.ten_number.tr;
    } else if (!regExpPhone.hasMatch(value.arabicNumberToEnglish)) {
      return HourlyTR.number_incorrect.tr;
    }
    return null;
  } else if (type == TextFieldValidatorType.Email) {
    if (value.isEmpty) {
      return HourlyTR.field_required.tr;
    } else if (!regExpEmail.hasMatch(value)||value.contains(' ')) {
      return HourlyTR.email_invalid.tr;
    } else {
      return null;
    }
  } else if (type == TextFieldValidatorType.RegisterEmail) {
    if (value.isEmpty) {
      return;
    } else if (!regExpEmail.hasMatch(value)) {
      return HourlyTR.email_invalid.tr;
    } else {
      return null;
    }
  } else if (type == TextFieldValidatorType.IdNumberSudia) {


    if (value.isEmpty) {
      return HourlyTR.field_required.tr;
    } else if (!value.arabicNumberToEnglish.startsWith('1')) {
      return GlobalWords.EnterValidNumber.tr;
    }else if (value.length < 10) {
      return GlobalWords.number_must_be_ten.tr;
    } else {
      return null;
    }
  }else if (type == TextFieldValidatorType.IDNumber) {


    if (value.isEmpty) {
      return HourlyTR.field_required.tr;
    } else if (!value.arabicNumberToEnglish.startsWith('1')&&!value.arabicNumberToEnglish.startsWith('2')) {
      return GlobalWords.EnterValidNumber.tr;
    }else if (value.length < 10) {
      return GlobalWords.number_must_be_ten.tr;
    } else {
      return null;
    }
  }

  else if (type == TextFieldValidatorType.IdNumberNotSaudia) {

    if (value.isEmpty) {
      return HourlyTR.field_required.tr;
    } else if (!value.arabicNumberToEnglish.startsWith('2')) {
      return GlobalWords.EnterValidNumber.tr;
    }else if (value.length < 10) {
      return GlobalWords.number_must_be_ten.tr;
    }else   {
      return null;
    }
  }

  else if (type == TextFieldValidatorType.Password) {
    if (value.isEmpty) {
      return HourlyTR.must_password.tr;
    } else if (value.length < 6) {
      return HourlyTR.pass_least_six_char.tr;
    } else if (value.length > 30) {
      return HourlyTR.pass_must_not_execeed_30.tr;
    } else {
      return null;
    }
  } else if (type == TextFieldValidatorType.ConfirmPassword) {
    if (value.isEmpty) {
      return HourlyTR.field_required.tr;
    } else if (value != firstPasswordForConfirm) {
      return HourlyTR.not_matching.tr;
    } else {
      return null;
    }
  } else if (type == TextFieldValidatorType.Code) {
    if (value.isEmpty) {
      return HourlyTR.field_required.tr;
    }
  } else if (type == TextFieldValidatorType.Optional) {
    return null;
  } else if (type == TextFieldValidatorType.Number) {
    if (value.isEmpty) {
      return HourlyTR.field_required.tr;
    }
    if (value.length != 10) {
      return HourlyTR.id_number_must_10.tr;
    }
    if (!regExpNumber.hasMatch(value.trim().replaceAll('‎', ''))) {
      return HourlyTR.not_contain_spechial_char.tr;
    }
  } else if (type == TextFieldValidatorType.DisplayText) {
    if (value.isEmpty) {
      return HourlyTR.field_required.tr;
    }
    if (value.length<2)
    {
      return GlobalWords.short_text.tr;
    }
  } else if (type == TextFieldValidatorType.Name) {
    if (value.isEmpty) {
      return HourlyTR.field_required.tr;
    }if (value.trim().isEmpty) {
      return HourlyTR.field_shouldNotEmptyText.tr;
    }
    if (value.length<2)
    {
      return GlobalWords.short_text.tr;
    }
    if (value.length>20)
    {
      return GlobalWords.long_text.tr;
    }

    if (!regExpName.hasMatch(value.trim().replaceAll('‎', ''))) {
      return HourlyTR.not_contain_spechial_char.tr;
    }

    return null;
  }
  else if (type == TextFieldValidatorType.nameWithOnlyOneSpace) {
    List<String> words = value.split(' ');
    if (value.isEmpty) {
      return isArabic ? 'هذا الحقل مطلوب' : '*required';
    }
    if (!regExpName.hasMatch(value.trim().replaceAll('‎', ''))) {
      return isArabic
          ? 'لا يجب ان يحتوي علي حروف خاصة'
          : 'don\'t enter special chars';
    }

    if ( value.trim().length < 2) {
      return isArabic
          ? 'يجب ان يحتوي الاسم علي حرفين او اكثر'
          : 'The name must contain two or more letters';
    }

    if(words.length == 2 && words.first.trim().length < 2){
      return isArabic
          ? 'يجب ان يحتوي المقطع الاول علي حرفين او اكثر'
          : 'The first section must contain two or more letters';
    }

    if((words.length == 2 && (words.last.trim().length < 2 && words.last.trim().isNotEmpty)) ){
      return isArabic
          ? 'يجب ان يحتوي المقطع التاني علي حرفين او اكثر'
          : 'The second section must contain two or more letters';
    }

    if (' '.allMatches(value.trim()).length > 1) {
      return isArabic
          ? 'قم بإدخال الإسم بشكل صحيح ليحتوي علي مقطعين علي الأكثر'
          : 'Enter the name correctly so that it contains two words at most';
    }
    return null;
  }

  else {
    if (value.isEmpty) {
      return HourlyTR.field_required.tr;
    }
    if (value.length < 2) {
      return GlobalWords.short_text.tr;
    }

    return null;
  }
}
