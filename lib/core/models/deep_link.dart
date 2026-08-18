class DeepLinkModel {
  String? status;
  GetDeepLinkResult? deepLink;

  DeepLinkModel({this.status, this.deepLink});

  DeepLinkModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    deepLink =
        json['deepLink'] != null ? GetDeepLinkResult.fromJson(json['deepLink']) : null;
  }
}

class GetDeepLinkResult {
  String? path;
  String? scheme;
  String? link;
  String? host;
  String? pID;
  String? deepLinkValue;
  String? sID;
  String? sT;

  GetDeepLinkResult({
    this.path,
    this.scheme,
    this.link,
    this.host,
    this.pID,
    this.sID,
    this.sT,
    this.deepLinkValue,
  });

  GetDeepLinkResult.fromJson(Map<String, dynamic> json) {
    path = json['path'];
    scheme = json['scheme'];
    link = json['link'];
    host = json['host'];
    pID = json['PID'];
    sID = json['SID'];
    sT = json['ST'];
    deepLinkValue = json['deep_link_value'];
  }
}
