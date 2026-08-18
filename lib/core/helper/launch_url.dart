import 'package:url_launcher/url_launcher.dart' as launcher;

class LaunchUrl {

  static Future<void> openUrl({required String url,bool withNewLauncher=false}) async {
    try{
      if(withNewLauncher){
        await launcher.launchUrl(Uri.parse(url));
      }else{
        await launcher.launch(
          url,
        );
      }
    }catch (_){
      throw 'URL: An error occurred';
    }
  }
 static Future<void> openPhoneCall({required String phoneNumber}) async {
   try{
     await  launcher.launchUrl(Uri(
       scheme: 'tel',
       path: phoneNumber,
     ));
   }catch (_){
     throw 'Call Phone: An error occurred';
   }

  }
}