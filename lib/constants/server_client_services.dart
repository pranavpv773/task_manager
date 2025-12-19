// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ServerClient {
  static const int _timeout = 180;

  /// Get request

  static Future<List> get(String url, BuildContext context) async {
    Map<String, String> headers = {"Content-Type": "application/json", "Accept": "application/json"};

    try {
      var response = await http.get(Uri.parse(url), headers: headers).timeout(const Duration(seconds: _timeout));
      var data = await _response(response);
      log("URL: $url body:$data ");

      if (data.first == 399) {}
      return data;
    } on SocketException catch (_) {
      return [600, "No internet"];
    } catch (e) {
      return [600, e.toString()];
    }
  }

  /// Post request

  static Future<List> post(
    String url, {
    Map<String, dynamic>? data,
    bool post = true,
    required BuildContext context,
  }) async {
    Map<String, String> headers = {"Content-Type": "application/json", "Accept": "application/json"};
    log("URL: $url body: $data");

    try {
      var body = json.encode(data);
      var response = await http
          .post(Uri.parse(url), body: post ? body : null, headers: headers)
          .timeout(const Duration(seconds: _timeout));

      var returnResponse = await _response(response);
      if (returnResponse.first == 399) {}
      return returnResponse;
    } on SocketException {
      return [600, "No internet"];
    } catch (e) {
      return [600, e.toString()];
    }
  }

  /// Put request

  static Future<List> put(
    String url, {
    Map<String, dynamic>? data,
    bool put = false,
    required BuildContext context,
  }) async {
    Map<String, String> headers = {"Content-Type": "application/json", "Accept": "application/json"};
    log("URL: $url body: $data");

    try {
      String? body = json.encode(data);
      var response = await http
          .put(Uri.parse(url), body: put ? null : body, headers: headers)
          .timeout(const Duration(seconds: _timeout));
      var returnResponse = await _response(response);
      if (returnResponse.first == 399) {}
      return returnResponse;
    } on SocketException {
      return [600, "No internet"];
    } catch (e) {
      return [600, e.toString()];
    }
  }

  /// Patch request

  static Future<List> patch(
    String url, {
    Map<String, dynamic>? data,
    bool patch = false,
    required BuildContext context,
  }) async {
    Map<String, String> headers = {"Content-Type": "application/json", "Accept": "application/json"};
    log("URL: $url body: $data");

    try {
      String? body = json.encode(data);
      var response = await http
          .patch(Uri.parse(url), body: patch ? null : body, headers: headers)
          .timeout(const Duration(seconds: _timeout));
      var returnResponse = await _response(response);
      if (returnResponse.first == 399) {}
      return returnResponse;
    } on SocketException {
      return [600, "No internet"];
    } catch (e) {
      return [600, e.toString()];
    }
  }

  /// Delete request

  static Future<List> delete(String url, {Map<String, dynamic>? data, required BuildContext context}) async {
    Map<String, String> headers = {"Content-Type": "application/json", "Accept": "application/json"};
    log("URL: $url body: $data");

    String? jsonData = data != null ? json.encode(data) : null;

    var response = await http.delete(Uri.parse(url), headers: headers, body: jsonData);
    var returnResponse = await _response(response);
    if (returnResponse.first == 399) {}
    return returnResponse;
  }

  // ------------------- ERROR HANDLING ------------------- \\

  static Future<List> _response(http.Response response) async {
    switch (response.statusCode) {
      case 200:
        return [response.statusCode, jsonDecode(response.body)];
      case 201:
        return [response.statusCode, jsonDecode(response.body)];
      case 202:
        return [response.statusCode, jsonDecode(response.body)];
      case 399:
        return [response.statusCode, jsonDecode(response.body)["message"] ?? jsonDecode(response.body)["error"]];
      case 400:
        return [response.statusCode, jsonDecode(response.body)["message"] ?? jsonDecode(response.body)["error"]];
      case 401:
        return [response.statusCode, jsonDecode(response.body)["message"] ?? jsonDecode(response.body)["error"]];
      case 403:
        return [response.statusCode, jsonDecode(response.body)["message"] ?? jsonDecode(response.body)["error"]];
      case 404:
        return [response.statusCode, jsonDecode(response.body)["message"], "You're using unregistered application"];
      case 500:
        return [response.statusCode, jsonDecode(response.body)["message"] ?? jsonDecode(response.body)["error"]];
      case 502:
        return [response.statusCode, "Server Crashed or under maintenance"];
      case 503:
        return [response.statusCode, jsonDecode(response.body)["message"] ?? jsonDecode(response.body)["error"]];
      case 600:
        return [response.statusCode, jsonDecode(response.body)["message"] ?? jsonDecode(response.body)["error"]];

      case 504:
        return [
          response.statusCode,
          {"message": "Request timeout", "code": 504, "status": "Cancelled"},
        ];
      default:
        return [response.statusCode, jsonDecode(response.body)["message"] ?? jsonDecode(response.body)["error"]];
    }
  }
}
