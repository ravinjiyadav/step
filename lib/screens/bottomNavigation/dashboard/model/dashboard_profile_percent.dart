
class DashboardProfilePercentModel {
  int? healthProfilePercentage;
  bool? isShow;
  int? isCityId;

  DashboardProfilePercentModel({this.healthProfilePercentage, this.isShow});

  DashboardProfilePercentModel.fromJson(Map<String, dynamic> json) {
    healthProfilePercentage = json['health_profile_percentage'];
    isShow = json['isShow'];
    isCityId = json['is_city_id'];
  }
}
