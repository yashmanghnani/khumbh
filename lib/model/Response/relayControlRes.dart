class RelayControlRes {
  String? rid;
  String? deviceId;
  String? relay1;
  String? relay2;
  String? relay3;
  String? relay4;
  String? relay5;
  String? relay6;
  String? relay7;
  String? relay8;
  String? lastUpdated;

  RelayControlRes({
    this.rid,
    this.deviceId,
    this.relay1,
    this.relay2,
    this.relay3,
    this.relay4,
    this.relay5,
    this.relay6,
    this.relay7,
    this.relay8,
    this.lastUpdated,
  });

  RelayControlRes.fromJson(Map<String, dynamic> json) {
    rid = json['rid'];
    deviceId = json['device_id'];
    relay1 = json['relay1'];
    relay2 = json['relay2'];
    relay3 = json['relay3'];
    relay4 = json['relay4'];
    relay5 = json['relay5'];
    relay6 = json['relay6'];
    relay7 = json['relay7'];
    relay8 = json['relay8'];
    lastUpdated = json['last_updated'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['rid'] = this.rid;
    data['device_id'] = this.deviceId;
    data['relay1'] = this.relay1;
    data['relay2'] = this.relay2;
    data['relay3'] = this.relay3;
    data['relay4'] = this.relay4;
    data['relay5'] = this.relay5;
    data['relay6'] = this.relay6;
    data['relay7'] = this.relay7;
    data['relay8'] = this.relay8;
    data['last_updated'] = this.lastUpdated;
    return data;
  }
}
