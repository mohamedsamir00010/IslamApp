class ApiRadio {
  int? id;
  String? name;
  String? url;
  String? recentDate;
  ApiRadio({
    required this.id,
    required this.name,
    required this.url,
    required this.recentDate,
  });

  factory ApiRadio.fromJson(Map<String, dynamic> json) {
    return ApiRadio(
      id: json['id'],
      name: json['name'],
      url: json['url'],
      recentDate: json['recent_date'], //*********************************** */
    );
  }
}
