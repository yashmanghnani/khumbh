class sensorDataRes {
  String? sid;
  String? deviceId;
  String? temp1;
  String? temp2;
  String? tempAvg;
  String? hum1;
  String? hum2;
  String? humAvg;
  String? co2;
  String? timestamp;

  sensorDataRes({
    this.sid,
    this.deviceId,
    this.temp1,
    this.temp2,
    this.tempAvg,
    this.hum1,
    this.hum2,
    this.humAvg,
    this.co2,
    this.timestamp,
  });

  sensorDataRes.fromJson(Map<String, dynamic> json) {
    sid = json['sid'];
    deviceId = json['device_id'];
    temp1 = json['temp1'];
    temp2 = json['temp2'];
    tempAvg = json['temp_avg'];
    hum1 = json['hum1'];
    hum2 = json['hum2'];
    humAvg = json['hum_avg'];
    co2 = json['co2'];
    timestamp = json['timestamp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['sid'] = this.sid;
    data['device_id'] = this.deviceId;
    data['temp1'] = this.temp1;
    data['temp2'] = this.temp2;
    data['temp_avg'] = this.tempAvg;
    data['hum1'] = this.hum1;
    data['hum2'] = this.hum2;
    data['hum_avg'] = this.humAvg;
    data['co2'] = this.co2;
    data['timestamp'] = this.timestamp;
    return data;
  }
}
