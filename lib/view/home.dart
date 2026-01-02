import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:internal_farming/consts/colors.dart';
import 'package:internal_farming/controller/AllControllers.dart';
import 'package:internal_farming/model/Request/thresholdReq.dart';
import 'package:lottie/lottie.dart';
import 'package:mvc_pattern/mvc_pattern.dart';
import 'package:loader_overlay/loader_overlay.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends StateMVC<HomeScreen> {
  bool isVisible = true;
  int selectedIndex = 0,
      selectedRelay1 = 0,
      selectedRelay2 = 0,
      selectedRelay3 = 0,
      selectedRelay4 = 0,
      selectedRelay5 = 0,
      selectedRelay6 = 0,
      selectedRelay7 = 0,
      selectedRelay8 = 0;
  String relay1 = "false",
      relay2 = "false",
      relay3 = "false",
      relay4 = "false",
      relay5 = "false",
      relay6 = "false",
      relay7 = "false",
      relay8 = "false";
  late TextEditingController _temp1Controller, _hum1Controller, _co1Controller;

  late AllControllers con;
  _HomeScreenState() : super(AllControllers()) {
    con = controller as AllControllers;
  }
  late Timer timerr;
  @override
  void initState() {
    startAnimate();
    startTimer();
    _temp1Controller = TextEditingController();
    _hum1Controller = TextEditingController();
    _co1Controller = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    if (mounted) {
      _temp1Controller.dispose();
      _hum1Controller.dispose();
      _co1Controller.dispose();
      timerr.cancel();
    }
    super.dispose();
  }

  startAnimate() {
    Timer.periodic(Duration(seconds: 5), (timer) {
      isVisible = false;
      setState(() {});
    });
  }

  startTimer() async {
    await con.relayControlCon(context);

    await con.sensorDataCon(context);
    selectedRelay1 = int.parse(con.relayControl.relay1!);
    selectedRelay2 = int.parse(con.relayControl.relay2!);
    selectedRelay3 = int.parse(con.relayControl.relay3!);
    selectedRelay4 = int.parse(con.relayControl.relay4!);
    selectedRelay5 = int.parse(con.relayControl.relay5!);
    selectedRelay6 = int.parse(con.relayControl.relay6!);
    selectedRelay7 = int.parse(con.relayControl.relay7!);
    selectedRelay8 = int.parse(con.relayControl.relay8!);
    setState(() {});
    timerr = Timer.periodic(Duration(minutes: 1), (timerr) async {
      await con.sensorDataCon(context);
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
    return LoaderOverlay(
      child: Scaffold(
        backgroundColor: bgColor,
        body: SingleChildScrollView(
          child: Column(
            children: [
              isVisible
                  ? Center(child: Lottie.asset('assets/lottie/hello.json'))
                  : Container(),
              !isVisible
                  ? con.relayControl.deviceId != null
                      ? Column(
                        children: [
                          SizedBox(height: size.height * 0.1),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  HapticFeedback.lightImpact();
                                  selectedIndex = 0;
                                  setState(() {
                                    startTimer();
                                  });
                                },
                                child: Column(
                                  children: [
                                    Text(
                                      "Get Status",
                                      style: TextStyle(
                                        fontSize: 25,
                                        fontWeight: FontWeight.bold,
                                        color:
                                            selectedIndex == 0
                                                ? Color(0xff4169E1)
                                                : Color(0xffd9d9d9),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 100,
                                      child: Divider(
                                        color:
                                            selectedIndex == 0
                                                ? Color(0xff4169E1)
                                                : Color(0xffd9d9d9),
                                        thickness: 2,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  HapticFeedback.lightImpact();
                                  selectedIndex = 1;
                                  timerr.cancel();
                                  setState(() {});
                                },
                                child: Column(
                                  children: [
                                    Text(
                                      "Set Status",
                                      style: TextStyle(
                                        fontSize: 25,
                                        fontWeight: FontWeight.bold,
                                        color:
                                            selectedIndex == 1
                                                ? Color(0xff4169E1)
                                                : Color(0xffd9d9d9),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 100,
                                      child: Divider(
                                        color:
                                            selectedIndex == 1
                                                ? Color(0xff4169E1)
                                                : Color(0xffd9d9d9),
                                        thickness: 2,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          selectedIndex == 0 ? getStatus() : setStatus(),
                        ],
                      )
                      : Container()
                  : Container(),
            ],
          ),
        ),
      ),
    );
  }

  Widget getStatus() {
    final Size size = MediaQuery.sizeOf(context);
    return Column(
      children: [
        SizedBox(height: size.height * 0.07),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [Text("Last updated: ${con.relayControl.lastUpdated!}")],
          ),
        ),
        Container(
          width: size.width,
          padding: EdgeInsets.all(20),
          margin: EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.white,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    "Device:  ",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(con.relayControl.deviceId!),
                ],
              ),
              Divider(),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        "Water Pump of cooler\nfor cold water/Hot water:  ",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    Text(con.relayControl.relay1 == "1" ? "On" : "Off"),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Text(
                      "Cooler Fan:  ",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(con.relayControl.relay2 == "1" ? "On" : "Off"),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Text(
                      "Humidifier:  ",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(con.relayControl.relay3 == "1" ? "On" : "Off"),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Text(
                      "Exhaust Fan:  ",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(con.relayControl.relay4 == "1" ? "On" : "Off"),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Text(
                      "Light:  ",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(con.relayControl.relay5 == "1" ? "On" : "Off"),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Text(
                      "Air Heater:  ",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(con.relayControl.relay6 == "1" ? "On" : "Off"),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Text(
                      "UV/specific light:  ",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(con.relayControl.relay7 == "1" ? "On" : "Off"),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Text(
                      "Relay 8:  ",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(con.relayControl.relay8 == "1" ? "On" : "Off"),
                  ],
                ),
              ),
              Divider(),

              Column(
                spacing: 10,
                children: [
                  Row(
                    children: [
                      Text(
                        "Temprature 1:  ",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(con.sensorData.temp1!),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        "Humidity 1:  ",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(con.sensorData.hum1!),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        "Temperature average:  ",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(con.sensorData.tempAvg!),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        "Temprature 2:  ",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(con.sensorData.temp2!),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        "Humidity 2:  ",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(con.sensorData.hum2!),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        "Humidity average:  ",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(con.sensorData.humAvg!),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        "Co2:  ",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(con.sensorData.co2!),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget setStatus() {
    final Size size = MediaQuery.sizeOf(context);
    return Column(
      children: [
        SizedBox(height: size.height * 0.07),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [Text("Last updated: ${con.sensorData.timestamp}")],
          ),
        ),
        Container(
          width: size.width,
          padding: EdgeInsets.all(20),
          margin: EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.white,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    "Device:  ",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(con.relayControl.deviceId!),
                ],
              ),
              Divider(),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Column(
                  spacing: 10,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Temprature:  ",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Flexible(
                          child: TextField(
                            controller: _temp1Controller,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              hintText: con.sensorData.temp1!,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          "Humidity:  ",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Flexible(
                          child: TextField(
                            controller: _hum1Controller,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              hintText: con.sensorData.hum1!,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          "Co2:  ",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Flexible(
                          child: TextField(
                            controller: _co1Controller,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              hintText: con.sensorData.co2!,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 20),
        SizedBox(
          width: size.width * .9,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF4169E1), // Royal Blue
            ),
            onPressed: () async {
              HapticFeedback.lightImpact();
              context.loaderOverlay.show();
              await con.thresholdCon(
                thresholdReq()
                  ..deviceId = con.relayControl.deviceId!
                  ..tempThreshold = int.parse(_temp1Controller.text)
                  ..humThreshold = int.parse(_hum1Controller.text)
                  ..co2Threshold = int.parse(_co1Controller.text),
                context,
              );
              context.loaderOverlay.hide();
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: Text(
                "Update",
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
          ),
        ),
        SizedBox(height: 50),
      ],
    );
  }
}
