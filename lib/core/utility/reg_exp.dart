RegExp regExpPhone = RegExp(
  r'^(05)([503649187])(\d{7})', // '[0-9]' can be simplified to '\d'
  caseSensitive: false,
  multiLine: false,
);
RegExp regExpEmail =  RegExp(
  r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
  caseSensitive: false,
  multiLine: false,
);

RegExp regExpName =  RegExp(
  r"^[\p{L} ,.'-]*$",
  caseSensitive: false,
  unicode: true,
  dotAll: true,
  multiLine: false,
);

RegExp regExpNumber =  RegExp(
  r"^(?:[0]9)?[0-9]{10}$",
  caseSensitive: false,
  unicode: true,
  dotAll: true,
  multiLine: false,
);
