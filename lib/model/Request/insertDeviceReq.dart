class insertDeviceReq {
  String? deviceId;
  int? status;

  insertDeviceReq({this.deviceId, this.status});

  insertDeviceReq.fromJson(Map<String, dynamic> json) {
    deviceId = json['device_id'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['device_id'] = this.deviceId;
    data['status'] = this.status;
    return data;
  }
}
