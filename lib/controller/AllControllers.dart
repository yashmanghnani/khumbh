import 'package:internal_farming/model/Repository.dart';
import 'package:internal_farming/model/Request/insertDeviceReq.dart';
import 'package:internal_farming/model/Request/thresholdReq.dart';
import 'package:internal_farming/model/Response/insertDeviceRes.dart';
import 'package:internal_farming/model/Response/relayControlRes.dart';
import 'package:internal_farming/model/Response/sensorDataRes.dart';
import 'package:internal_farming/model/Response/thresholdRes.dart';
import 'package:mvc_pattern/mvc_pattern.dart';
import 'package:fluttertoast/fluttertoast.dart';

class AllControllers extends ControllerMVC {
  factory AllControllers([StateMVC? state]) =>
      _this ??= AllControllers._(state);
  AllControllers._(super.state);
  static AllControllers? _this;

  RelayControlRes relayControl = RelayControlRes();
  sensorDataRes sensorData = sensorDataRes();

  insertDeviceCon(insertDeviceReq data, context) async {
    insertDeviceRes response = await ApiInsertDeviceRepository().fetchData(
      data,
    );
    Fluttertoast.showToast(msg: response.message!);
  }

  relayControlCon(context) async {
    RelayControlRes response = await ApiRelayControllRepository().fetchData();
    _this!.relayControl = response;
    setState(() {});
  }

  sensorDataCon(context) async {
    sensorDataRes response = await ApiSensorDataRepository().fetchData();
    _this!.sensorData = response;
    setState(() {});
  }

  thresholdCon(thresholdReq data, context) async {
    thresholdRes response = await ApiThresholdRepository().fetchData(data);
    Fluttertoast.showToast(msg: response.message!);
  }
}
