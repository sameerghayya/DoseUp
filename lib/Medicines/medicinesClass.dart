class Medicine {
  final int medicineId;
  final int scientificNameId;
  final String scientificName;
  final String scientificNameWarnings;
  final String barcode;
  final String tradeName;
  final String manufacturerName;
  final String type;
  final String dose;
  final int availableQuantity;
  final num sellingPrice;

  Medicine({
    required this.medicineId,
    required this.scientificNameId,
    required this.scientificName,
    required this.scientificNameWarnings,
    required this.barcode,
    required this.tradeName,
    required this.manufacturerName,
    required this.type,
    required this.dose,
    required this.availableQuantity,
    required this.sellingPrice,
  });

  factory Medicine.fromJson(Map<String, dynamic> json) {
    return Medicine(
      medicineId: json['medicine_id'],
      scientificNameId: json['scientific_name_id'],
      scientificName: json['scientific_name'],
      scientificNameWarnings: json['scientific_name_warnings'],
      barcode: json['barcode'],
      tradeName: json['trade_name'],
      manufacturerName: json['manufacturer_name'],
      type: json['type'],
      dose: json['dose'],
      availableQuantity: json['available_quantity'],
      sellingPrice: json['selling_price'],
    );
  }
}
