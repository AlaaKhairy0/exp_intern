class ServiceModel {
  final String? id;
  final String? name;
  final String? description;
  final String? iconUrl;
  final String? serviceBackImageUrl;
  final String? serviceNote;

  ServiceModel({
    this.id,
    this.name,
    this.description,
    this.iconUrl,
    this.serviceBackImageUrl,
    this.serviceNote,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      iconUrl: json['iconUrl']?.toString().trim(),
      serviceBackImageUrl: json['serviceBackImageUrl'],
      serviceNote: json['serviceNote'],
    );
  }

}