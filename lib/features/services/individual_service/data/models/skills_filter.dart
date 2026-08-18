class SkillsFilter {
  final String? image;
  final bool? hasPackage;
  final String? description;
  final String? key;
  final String? value;

  SkillsFilter({
    this.image,
    this.hasPackage,
    this.description,
    this.key,
    this.value,
  });

  factory SkillsFilter.fromJson(Map<String, dynamic> json) {
    return SkillsFilter(
      image: json['image'] as String?,
      hasPackage: json['hasPackage'] as bool?,
      description: json['description'] as String?,
      key: json['key'] as String?,
      value: json['value'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'image': image,
      'hasPackage': hasPackage,
      'description': description,
      'key': key,
      'value': value,
    };
  }
}