class User {
  String? role;
  bool? isNotify;
  int? id;
  String? name;
  String? location;
  String? avatar;
  bool? hasActiveSubscription;

  User(
      {this.role,
        this.isNotify,
        this.id,
          this.name,
        this.location,
        this.avatar,
        this.hasActiveSubscription});
factory User.fromJson(Map<String, dynamic> json){
  return User( role :json['role'],
      isNotify : json['is_notify'],
      id :json['id'],
      name : json['name'],
      location : json['location'],
      avatar : json['avatar'],
      hasActiveSubscription :json['has_active_subscription'],);
}

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['role'] = this.role;
    data['is_notify'] = this.isNotify;
    data['id'] = this.id;
    data['name'] = this.name;
    data['location'] = this.location;
    data['avatar'] = this.avatar;
    data['has_active_subscription'] = this.hasActiveSubscription;
    return data;
  }
}