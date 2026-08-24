import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Response;

import '../../widgets/request_item.dart';

class NetworkLoggerInterceptor extends Interceptor {
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    _addRequestToList(
      url: response.requestOptions.uri.toString(),
      method: response.requestOptions.method,
      headers: response.requestOptions.headers,
      body: response.requestOptions.data,
      statusCode: response.statusCode,
      responseBody: response.data,
    );
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _addRequestToList(
      url: err.requestOptions.uri.toString(),
      method: err.requestOptions.method,
      headers: err.requestOptions.headers,
      body: err.requestOptions.data,
      statusCode: err.response?.statusCode ?? 0,
      responseBody: err.response?.data ?? err.message,
    );
    super.onError(err, handler);
  }

  void _addRequestToList({
    required String url,
    required String method,
    required Map<String, dynamic> headers,
    required dynamic body,
    required int? statusCode,
    required dynamic responseBody,
  }) {
    try {
      request.add(
        Request(
          url: url,
          actionType: method,
          status: statusCode.toString(),
          header: json.encode(headers),
          body: body != null ? json.encode(body) : 'null',
          response: responseBody != null ? json.encode(responseBody) : 'null',
        ),
      );

      final context = Get.context;
      if (context != null) {
        Element? element;
        context.visitChildElements((child) {
          element = child;
        });
        if (element != null) {
          element!.markNeedsBuild();
        }
      }
    } catch (e) {
      print("Error in NetworkLoggerInterceptor: $e");
    }
  }
}