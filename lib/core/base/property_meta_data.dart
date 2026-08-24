import 'package:flutter/material.dart';

class PropertyMetadata {
  final String type;
  final int? round;
  final PropertyStyle? style;

  PropertyMetadata({required this.type, this.round, this.style});

  factory PropertyMetadata.fromJson(Map<String, dynamic> json) {
    return PropertyMetadata(
      type: json['type'] ?? 'string',
      round: json['round'],
      style: json['style'] != null ? PropertyStyle.fromJson(json['style']) : null,
    );
  }
}

class PropertyStyle {
  final bool isBold;
  final bool isStrike;
  final Color? color;

  PropertyStyle({required this.isBold, required this.isStrike, this.color});

  factory PropertyStyle.fromJson(Map<String, dynamic> json) {
    return PropertyStyle(
      isBold: json['isBold'] == true,
      isStrike: json['isStrike'] == true,
      color: json['color'] != null
          ? Color(int.parse(json['color'].replaceAll('"', '')))
          : null,
    );
  }
}