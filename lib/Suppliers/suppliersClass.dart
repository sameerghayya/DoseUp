class Suppliers {
  int id;
  String name;
  String phone;
  String createdAt;
  String? address;

  Suppliers(
      {required this.id,
      required this.name,
      required this.phone,
      required this.createdAt,
      required this.address});

  factory Suppliers.fromJson(Map<String, dynamic> json) {
    return Suppliers(
      id: json['id'],
      name: json['name'],
      phone: json['phone'],
      createdAt: json['creation_date'],
      address: json['address'],
    );
  }
}
