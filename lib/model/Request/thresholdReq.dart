class thresholdReq {
  String? deviceId;
  int? tempThreshold;
  int? humThreshold;
  int? co2Threshold;

  thresholdReq({
    this.deviceId,
    this.tempThreshold,
    this.humThreshold,
    this.co2Threshold,
  });

  thresholdReq.fromJson(Map<String, dynamic> json) {
    deviceId = json['device_id'];
    tempThreshold = json['temp_threshold'];
    humThreshold = json['hum_threshold'];
    co2Threshold = json['co2_threshold'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['device_id'] = this.deviceId;
    data['temp_threshold'] = this.tempThreshold;
    data['hum_threshold'] = this.humThreshold;
    data['co2_threshold'] = this.co2Threshold;
    return data;
  }
}
