class PluginModel {
  final String id;
  final String name;
  final String desc;
  final String category;

  PluginModel({
    required this.id,
    required this.name,
    required this.desc,
    required this.category,
  });

  factory PluginModel.fromMap(Map<String, dynamic> map) {
    return PluginModel(
      id: map['id'] as String,
      name: map['name'] as String,
      desc: map['desc'] as String,
      category: map['category'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'desc': desc, 'category': category};
  }
}
