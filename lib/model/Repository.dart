import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:internal_farming/consts/LocalDB.dart';
import 'package:internal_farming/model/Request/insertDeviceReq.dart';
import 'package:internal_farming/model/Request/thresholdReq.dart';
import 'package:http/http.dart' as http;
import 'package:internal_farming/model/Response/insertDeviceRes.dart';
import 'package:internal_farming/model/Response/relayControlRes.dart';
import 'package:internal_farming/model/Response/sensorDataRes.dart';
import 'package:internal_farming/model/Response/thresholdRes.dart';

ValueNotifier<LocalDB> localDB = ValueNotifier<LocalDB>(LocalDB());

String baseUrl = "https://technoparticles.com/khumb/iot";

Map<String, String> headers = {'Content-Type': 'application/json'};

Future<Map<String, dynamic>> hitNullApi(Uri uri) async {
  try {
    final response = await http.post(uri, headers: headers);
    return json.decode(response.body);
  } catch (e) {
    await hitNullApi(uri);
    return json.decode("");
  }
}

Future<Map<String, dynamic>> hitApi(Uri uri, data) async {
  try {
    final response = await http.post(
      uri,
      headers: headers,
      body: jsonEncode(data),
    );
    return json.decode(response.body);
  } catch (e) {
    await hitNullApi(uri);
    return json.decode("");
  }
}

//insert device
class ApiInsertDeviceRepository {
  Future<insertDeviceRes> fetchData(insertDeviceReq data) async {
    Uri uri = Uri.parse('$baseUrl/insert_device');
    return insertDeviceRes.fromJson(await hitApi(uri, data));
  }
}

//relay control
class ApiRelayControllRepository {
  Future<RelayControlRes> fetchData() async {
    Uri uri = Uri.parse('$baseUrl/relay_control');
    return RelayControlRes.fromJson(await hitNullApi(uri));
  }
}

//sensor data
class ApiSensorDataRepository {
  Future<sensorDataRes> fetchData() async {
    Uri uri = Uri.parse('$baseUrl/sensor_data');
    return sensorDataRes.fromJson(await hitNullApi(uri));
  }
}

//threshold
class ApiThresholdRepository {
  Future<thresholdRes> fetchData(thresholdReq data) async {
    Uri uri = Uri.parse('$baseUrl/threshold');
    return thresholdRes.fromJson(await hitApi(uri, data));
  }
}
