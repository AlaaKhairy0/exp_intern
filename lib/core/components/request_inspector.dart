import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../routes/routes.dart';
import '../utility/app_theme.dart';

List<InspectorItem> allInspectorItems = [];
class RequestInspector extends StatelessWidget {
  const RequestInspector({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      backgroundColor: AppColors.mainColor,
      onPressed: () {
        inspectorDialog(context: Get.context!, child: SizedBox(
          width: 1.sw,
          child: Column(
            children: [
              Column(
                  children:
                  allInspectorItems.reversed.map((e) => InkWell(
                      onTap: (){
                        inspectorDialog(context: Get.context!, child: InkWell(
                          onTap: (){
                            Clipboard.setData(ClipboardData(text:
                            "STATUS CODE ${e.status}\nURL => ${e.url}\nBODY => ${const JsonEncoder.withIndent('  ').convert(json.decode(e.body.toString()))}\nRESPONSE => ${e.response !='Empty' ?const JsonEncoder.withIndent('  ').convert(json.decode(e.response.toString())):e.response.toString()}\nHeader => ${const JsonEncoder.withIndent('  ').convert(json.decode(e.header.toString()))}\n"
                            )).then((_) {
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                backgroundColor: AppColors.secondaryColor,
                                content: Text("Document Copy",textAlign: TextAlign.center,style: TextStyle(color: AppColors.white,fontWeight: FontWeight.bold)),
                              ));
                            });
                          },
                          child: Directionality(
                            textDirection: TextDirection.ltr,
                            child:Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("STATUS CODE => ${e.status}" ,
                                  style: TextStyle(color: e.status.toString() =="200" ? Colors.green : Colors.red),),
                                SizedBox(height: 4.h,),
                                Text(e.actionType.toString().toUpperCase() , style: TextStyle(color:  e.status.toString() =="200" ? Colors.green : Colors.red),),
                                SizedBox(height: 10.h,),
                                const Divider(thickness: 1),
                                const Text("URL =>" ),
                                Text(e.url.toString() ),
                                SizedBox(height: 10.h,),
                                e.body.toString()=='null'?const SizedBox():
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    const Text("BODY =>" ),
                                    Text(const JsonEncoder.withIndent('  ').convert(json.decode(e.body.toString())) ),
                                    const Divider(thickness: 1),
                                    SizedBox(height: 10.h,),
                                  ],
                                ),
                                const Divider(thickness: 1),
                                SizedBox(height: 10.h,),
                                const Text("RESPONSE => " ),
                                e.response!='Empty'?
                                Text(const JsonEncoder.withIndent('  ').convert(json.decode(e.response.toString())),):Text(e.response.toString()),
                                const Divider(thickness: 1),
                                SizedBox(height: 10.h,),
                                const Text("Header =>" ),
                                Text(const JsonEncoder.withIndent('  ').convert(json.decode(e.header.toString()))),
                              ],
                            ),
                          ),
                        ));
                      } ,
                      child:  Directionality(
                        textDirection: TextDirection.ltr,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("STATUS CODE ${e.status}" ,
                              style: TextStyle(color: e.status.toString() =="200" ? Colors.green : Colors.red),),
                            SizedBox(height: 4.h,),
                            Text(e.actionType.toString().toUpperCase() , style: TextStyle(color:  e.status.toString() =="200" ? Colors.green : Colors.red),),
                            SizedBox(height: 10.h,),
                            Text(e.url.toString() ),
                            SizedBox(height: 10.h,),
                            const Divider(thickness: 1),
                          ],
                        ),
                      )
                  )).toList()
              ),

              allInspectorItems.isNotEmpty ? const SizedBox(): const Text("No Requests Found"),

              allInspectorItems.isNotEmpty ?
              InkWell(
                onTap: (){
                  allInspectorItems.clear();
                  goBack();
                },
                child: const Text("DELETE ALL REQUESTS" , style: TextStyle(color: Colors.red),) , )
                  : const SizedBox()
            ],
          ),
        ));
      },
      child: Icon(
        Icons.account_tree_outlined,
        color: Colors.white,
         size: 24.r,
      ),
    );
  }
}

class InspectorItem {
  InspectorItem({
    this.status,
    this.response,
    this.url,
    this.header,
    this.body,
    this.actionType,
  });

  String? status;
  String? response ;
  String? url;
  String? header;
  String? body;
  String? actionType;

}

inspectorDialog({
  required BuildContext context,
  required Widget child,
  double? borderRadius ,
  bool barrierDismissible = true,
}) async {
  return await showDialog(
    barrierDismissible: barrierDismissible,
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return SimpleDialog(
            shape: RoundedRectangleBorder(
                borderRadius:  BorderRadius.all(Radius.circular(borderRadius?? 30.sp))),
            contentPadding: EdgeInsets.all(15.sp),
            children: [child],
          );
        },
      );
    },
  );
}