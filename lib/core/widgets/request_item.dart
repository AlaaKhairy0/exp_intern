import 'dart:convert';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';


void goBack() {
  if (Get.context != null) {
    Navigator.of(Get.context!).pop();
  }
}

void customAlertChild({required BuildContext context, required Widget child}) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      content: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.9,
          maxHeight: MediaQuery.of(context).size.height * 0.8,
        ),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: child,
        ),
      ),
    ),
  );
}


class RequestItem extends StatefulWidget {
  const RequestItem({super.key});

  @override
  State<RequestItem> createState() => _RequestItemState();
}

class _RequestItemState extends State<RequestItem> {
  @override
  Widget build(BuildContext context) {
    final double fullScreenWidth = context.screenWidth;

    return FloatingActionButton(
      backgroundColor: context.colors.secondary,
      onPressed: () {
        customAlertChild(
            context: Get.context!,
            child: SizedBox(
              width: fullScreenWidth,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Column(
                      children: request.reversed
                          .map((e) => InkWell(
                          onTap: () {
                            customAlertChild(
                                context: Get.context!,
                                child: InkWell(
                                  onTap: () {
                                    Clipboard.setData(ClipboardData(
                                        text: "STATUS CODE" +
                                            " " +
                                            e.status.toString() +
                                            "\n" +
                                            "URL =>" +
                                            " " +
                                            e.url.toString() +
                                            "\n" +
                                            "Header =>" +
                                            " " +
                                            JsonEncoder.withIndent('  ')
                                                .convert(json.decode(e.header
                                                .toString())) +
                                            "\n" +
                                            "BODY =>" +
                                            " " +
                                            JsonEncoder.withIndent('  ')
                                                .convert(json.decode(e.body
                                                .toString())) +
                                            "\n" +
                                            "RESPONSE =>" +
                                            " " +
                                            JsonEncoder.withIndent('  ')
                                                .convert(json.decode(
                                                e.response.toString())) +
                                            "\n"))
                                        .then((_) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(SnackBar(
                                        backgroundColor:
                                        context.colors.primary,
                                        content:  Text("Document Copy",
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                                color: context.colors.onPrimary,
                                                fontWeight:
                                                FontWeight.bold)),
                                      ));
                                    });
                                  },
                                  child: Directionality(
                                    textDirection: TextDirection.ltr,
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "STATUS CODE =>" +
                                              " " +
                                              e.status.toString(),
                                          style: TextStyle(
                                              color:
                                              e.status.toString() ==
                                                  "200"
                                                  ? Colors.green
                                                  : Colors.red),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          e.actionType
                                              .toString()
                                              .toUpperCase(),
                                          style: TextStyle(
                                              color:
                                              e.status.toString() ==
                                                  "200"
                                                  ? Colors.green
                                                  : Colors.red),
                                        ),
                                        const SizedBox(height: 10),
                                         Divider(thickness: 1,color: context.colors.tertiary.withOpacity(.4)),
                                        const Text("URL =>"),
                                        Text(e.url.toString()),
                                         Divider(thickness: 1,color: context.colors.tertiary.withOpacity(.4)),
                                        const SizedBox(height: 10),
                                        const Text("Header =>"),
                                        Text(const JsonEncoder.withIndent(
                                            '  ')
                                            .convert(json.decode(
                                            e.header.toString()))),
                                         Divider(thickness: 1,color: context.colors.tertiary.withOpacity(.4)),
                                        const SizedBox(height: 10),
                                        e.body.toString() == 'null' || e.body.toString().isEmpty
                                            ? const SizedBox()
                                            : Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                          MainAxisAlignment.start,
                                          children: [
                                            const Text("BODY =>"),
                                            Text(const JsonEncoder
                                                .withIndent('  ')
                                                .convert(json.decode(e.body.toString()))),
                                             Divider(thickness: 1,color: context.colors.tertiary.withOpacity(.4)),
                                            const SizedBox(height: 10),
                                          ],
                                        ),
                                         Divider(thickness: 1,color:context.colors.tertiary.withOpacity(.4)),
                                        const SizedBox(height: 10),
                                        const Text("RESPONSE => "),
                                        Text(
                                          JsonEncoder.withIndent('  ')
                                              .convert(json.decode(
                                              e.response.toString())),
                                        )
                                      ],
                                    ),
                                  ),
                                ));
                          },
                          child: Directionality(
                            textDirection: TextDirection.ltr,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "STATUS CODE" + " " + e.status.toString(),
                                  style: TextStyle(
                                      color: e.status.toString() == "200"
                                          ? Colors.green
                                          : Colors.red),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  e.actionType.toString().toUpperCase(),
                                  style: TextStyle(
                                      color: e.status.toString() == "200"
                                          ? Colors.green
                                          : Colors.red),
                                ),
                                const SizedBox(height: 10),
                                Text(e.url.toString()),
                                const SizedBox(height: 10),
                                 Divider(thickness: 1,color: context.colors.tertiary.withOpacity(.4)),
                              ],
                            ),
                          )))
                          .toList()),
                  request.isNotEmpty ? const SizedBox() : const Text("No Requests Found"),
                  request.isNotEmpty
                      ? InkWell(
                    onTap: () {
                      request.clear();
                      goBack();
                    },
                    child: const Text(
                      "DELETE ALL REQUESTS",
                      style: TextStyle(color: Colors.red),
                    ),
                  )
                      : const SizedBox()
                ],
              ),
            ));
      },
      child: const Icon(
        Icons.account_tree_outlined,
        color: Colors.white,
      ),
    );
  }
}

List<Request> request = [];

class Request {
  Request({
    this.status,
    this.response,
    this.url,
    this.header,
    this.body,
    this.actionType,
  });

  String? status;
  String? response;
  String? url;
  String? header;
  String? body;
  String? actionType;
}