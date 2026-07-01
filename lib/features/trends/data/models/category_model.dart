class Category {
  final String code;
  final String name;
  final String icon;

  const Category({
    required this.code,
    required this.name,
    required this.icon,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      code: json['code'] as String,
      name: json['name'] as String,
      icon: json['icon'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'code': code,
        'name': name,
        'icon': icon,
      };
}
