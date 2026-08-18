// ignore_for_file: unnecessary_null_in_if_null_operators

class EmployeeItem {
  EmployeeItem({
    this.model,
    this.totalCount,
    this.totalCountInPages,
  });

  List<EmployeeInfo>? model;
  int? totalCount;
  int? totalCountInPages;

  factory EmployeeItem.fromJson(Map<String, dynamic> json) => EmployeeItem(
    model: json["model"] == null ? [] : List<EmployeeInfo>.from(json["model"].map((x) => EmployeeInfo.fromJson(x))),
    totalCount: json["totalCount"] ?? null,
    totalCountInPages: json["totalCountInPages"] ?? null,
  );

  Map<String, dynamic> toJson() => {
    "model": model == null ? null : List<dynamic>.from(model!.map((x) => x.toJson())),
    "totalCount": totalCount ?? 0,
    "totalCountInPages": totalCountInPages ?? 0,
  };
}
class EmployeeInfo {
  EmployeeInfo({
    this.employeeId,
    this.age,
    this.image,
    this.idNumber,
    this.statusCode,
    this.notes,
    this.candidateId,
    this.indvContractRequestId,
    this.employeeType,
    this.englishName,
    this.arabicName,
    this.name,
    this.nationalityName,
    this.professionName,
    this.religion,
    this.religionName,
    this.extraNotes,
    this.gender,
    this.genderName,
    this.maritalStatus,
    this.maritalStatusName,
    this.vedioUrl,
    this.prevExperiences,
    this.experienceCount,
    this.empExperience,
    this.experiancePeriod,
    this.languages,
    this.videoName,
    this.skills,
    this.treatChildren,
    this.speakEnglish,
    this.speakArabic,
    this.automaticDriving,
    this.manualDriving,
    this.cleaning,
    this.canCook,
    this.treatOld,
    this.videoUrl,
  });

  String? employeeId;
  int? age;
  String? image;
  String? videoUrl;
  String? idNumber;
  int? statusCode;
  String? notes;
  String? candidateId;
  dynamic indvContractRequestId;
  int? employeeType;
  String? englishName;
  String? arabicName;
  String? name;
  String? nationalityName;
  String? professionName;
  dynamic religion;
  String? religionName;
  String? extraNotes;
  int? gender;
  String? genderName;
  int? maritalStatus;
  String? maritalStatusName;
  dynamic vedioUrl;
  dynamic prevExperiences;
  dynamic experienceCount;
  dynamic empExperience;
  double? experiancePeriod;
  List<Info>? languages;
  dynamic videoName;
  List<Info>? skills;
  bool? treatChildren;
  bool? speakEnglish;
  bool? speakArabic;
  bool? automaticDriving;
  bool? manualDriving;
  bool? cleaning;
  bool? canCook;
  bool? treatOld;

  factory EmployeeInfo.fromJson(Map<String, dynamic> json) => EmployeeInfo(
    employeeId: json["employeeId"] ?? '',
    age: json["age"] ?? '' as int?,
    image: json["image"] ?? null,
    videoUrl: json["videoUrl"] ?? null,
    idNumber: json["idNumber"] ?? '',
    statusCode: json["statusCode"] ?? '' as int?,
    notes: json["notes"],
    candidateId: json["candidateId"] ?? '',
    indvContractRequestId: json["indvContractRequestId"],
    employeeType: json["employeeType"] ?? '' as int?,
    englishName: json["englishName"] ?? '',
    arabicName: json["arabicName"] ?? '',
    name: json["name"] ?? '',
    nationalityName: json["nationalityName"] ?? '',
    professionName: json["professionName"] ?? '',
    religion: json["religion"],
    religionName: json["religionName"] ?? '',
    extraNotes: json["extraNotes"],
    gender: json["gender"] ?? 0,
    genderName: json["genderName"] ?? '',
    maritalStatus: json["maritalStatus"] ?? null,
    maritalStatusName: json["maritalStatusName"] ?? null,
    vedioUrl: json["vedioUrl"],
    prevExperiences: json["prevExperiences"],
    experienceCount: json["experienceCount"],
    empExperience: json["empExperience"],
    experiancePeriod: json["experiancePeriod"] ?? 0,
    languages: json["languages"] == null ? [] : List<Info>.from(json["languages"].map((x) => Info.fromJson(x))),
    videoName: json["videoName"],
    skills: json["skills"] == null ? [] : List<Info>.from(json["skills"].map((x) => Info.fromJson(x))),
    treatChildren: json["treatChildren"] ?? null,
    speakEnglish: json["speakEnglish"] ?? null,
    speakArabic: json["speakArabic"] ?? null,
    automaticDriving: json["automaticDriving"] ?? null,
    manualDriving: json["manualDriving"] ?? null,
    cleaning: json["cleaning"] ?? null,
    canCook: json["canCook"] ?? null,
    treatOld: json["treatOld"] ?? null,
  );

  Map<String, dynamic> toJson() => {
    "employeeId": employeeId ?? null,
    "age": age ?? null,
    "image": image,
    "videoUrl": videoUrl,
    "idNumber": idNumber ?? null,
    "statusCode": statusCode ?? null,
    "notes": notes,
    "candidateId": candidateId ?? null,
    "indvContractRequestId": indvContractRequestId,
    "employeeType": employeeType ?? null,
    "englishName": englishName ?? null,
    "arabicName": arabicName ?? null,
    "name": name ?? null,
    "nationalityName": nationalityName ?? null,
    "professionName": professionName ?? null,
    "religion": religion,
    "religionName": religionName ?? null,
    "extraNotes": extraNotes,
    "gender": gender ?? null,
    "genderName": genderName ?? null,
    "maritalStatus": maritalStatus ?? null,
    "maritalStatusName": maritalStatusName ?? null,
    "vedioUrl": vedioUrl,
    "prevExperiences": prevExperiences,
    "experienceCount": experienceCount,
    "empExperience": empExperience,
    "experiancePeriod": experiancePeriod ?? null,
    "languages": languages == null ? null : List<dynamic>.from(languages!.map((x) => x.toJson())),
    "videoName": videoName,
    "skills": skills == null ? null : List<dynamic>.from(skills!.map((x) => x.toJson())),
    "treatChildren": treatChildren ?? null,
    "speakEnglish": speakEnglish ?? null,
    "speakArabic": speakArabic ?? null,
    "automaticDriving": automaticDriving ?? null,
    "manualDriving": manualDriving ?? null,
    "cleaning": cleaning ?? null,
    "canCook": canCook ?? null,
    "treatOld": treatOld ?? null,
  };
}
class Info {
  Info({
    this.name,
    this.icone,
    this.category,
  });

  String? name;
  String?  icone;
  int? category;

  factory Info.fromJson(Map<String, dynamic> json) => Info(
    name: json["name"] ?? null,
    icone: json["icone"],
    category: json["category"],
  );

  Map<String, dynamic> toJson() => {
    "name": name ?? null,
    "icone": icone,
  };
}
class Candidate {
  Candidate({
    this.name,
    this.nationalityName,
    this.professionName,
    this.religion,
    this.religionName,
    this.gender,
    this.genderName,
    this.maritalStatus,
    this.maritalStatusName,
    this.birthdate,
    this.age,
    this.experiancePeriod,
    this.careOfElderly,
    this.canCook,
    this.speakEnglish,
    this.speakArabic,
    this.dealWithChildren,
    this.candidateId,
    this.washingClothes,
    this.ironing,
    this.cleaning,
    this.otherSkills,
    this.automaticDriving,
    this.manualDriving,
    this.clean,
  });

  String? name;
  dynamic nationalityName;
  dynamic professionName;
  dynamic religion;
  dynamic religionName;
  dynamic gender;
  dynamic genderName;
  int? maritalStatus;
  String? maritalStatusName;
  dynamic birthdate;
  int? age;
  dynamic experiancePeriod;
  bool? careOfElderly;
  bool? canCook;
  bool? speakEnglish;
  bool? speakArabic;
  bool? dealWithChildren;
  dynamic candidateId;
  dynamic washingClothes;
  dynamic ironing;
  bool? cleaning;
  dynamic otherSkills;
  bool? automaticDriving;
  bool? manualDriving;
  dynamic clean;

  factory Candidate.fromJson(Map<String, dynamic> json) => Candidate(
    name: json["name"],
    nationalityName: json["nationalityName"],
    professionName: json["professionName"],
    religion: json["religion"],
    religionName: json["religionName"],
    gender: json["gender"],
    genderName: json["genderName"],
    maritalStatus: json["maritalStatus"],
    maritalStatusName: json["maritalStatusName"],
    birthdate: json["birthdate"],
    age: json["age"],
    experiancePeriod: json["experiancePeriod"],
    careOfElderly: json["careOfElderly"],
    canCook: json["canCook"],
    speakEnglish: json["speakEnglish"],
    speakArabic: json["speakArabic"],
    dealWithChildren: json["dealWithChildren"],
    candidateId: json["candidateId"],
    washingClothes: json["washingClothes"],
    ironing: json["ironing"],
    cleaning: json["cleaning"],
    otherSkills: json["otherSkills"],
    automaticDriving: json["automaticDriving"],
    manualDriving: json["manualDriving"],
    clean: json["clean"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "nationalityName": nationalityName,
    "professionName": professionName,
    "religion": religion,
    "religionName": religionName,
    "gender": gender,
    "genderName": genderName,
    "maritalStatus": maritalStatus,
    "maritalStatusName": maritalStatusName,
    "birthdate": birthdate,
    "age": age,
    "experiancePeriod": experiancePeriod,
    "careOfElderly": careOfElderly,
    "canCook": canCook,
    "speakEnglish": speakEnglish,
    "speakArabic": speakArabic,
    "dealWithChildren": dealWithChildren,
    "candidateId": candidateId,
    "washingClothes": washingClothes,
    "ironing": ironing,
    "cleaning": cleaning,
    "otherSkills": otherSkills,
    "automaticDriving": automaticDriving,
    "manualDriving": manualDriving,
    "clean": clean,
  };
}
