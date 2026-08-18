
class SelectPackagePost {
  SelectPackagePost({
    this.houseBuildingId,
    this.pricingId,
    this.deliveryCost,
    this.contactId,
    this.selectEmployeeFromSite,
  });

  String? houseBuildingId;
  String? pricingId;
  String? deliveryCost;
  String? contactId;
  bool? selectEmployeeFromSite;

  factory SelectPackagePost.fromJson(Map<String, dynamic> json) => SelectPackagePost(
    houseBuildingId: json["houseBuildingId"] ?? null,
    pricingId: json["pricingId"] ?? null,
    contactId: json["contactId"] ?? null,
    deliveryCost: json["deliveryCost"] ?? null,
    selectEmployeeFromSite: json["selectEmployeeFromSite"] ?? null,
  );

  Map<String, dynamic> toJson() => {
    "houseBuildingId": houseBuildingId ?? null,
    "pricingId": pricingId ?? null,
    "contactId": contactId ?? null,
    "deliveryCost": deliveryCost ?? null,
    "selectEmployeeFromSite": selectEmployeeFromSite ?? null,
  };
}