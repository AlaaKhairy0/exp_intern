// ignore_for_file: constant_identifier_names

enum PricingType {
  Weekly, // send to api 11111
  Monthly,
}

getPricingType(PricingType pricingType) {
  if (pricingType == PricingType.Weekly) return 'Weekly';
}

enum PackageType {
  FixedPackage,
  CreatePackage,
}

class ServiceType {
  static const String individualServiceType = '1';
  static const String hourlyServiceType = '2';
  static const String offerServiceType = '4';
  static const String renewServiceType = '3';
  static const String none = '0';
}
