import 'dart:convert';

class Purchase {
  int? supplierID;
  final List<Batches> batches;
  Purchase({required this.supplierID, required this.batches});

  Map<String, dynamic> toJson() => {
        'supplier_id': supplierID,
        'batches': batches.map((batch) => batch.toJson()).toList(),
      };
}

class Batches {
  String? barcode;
  int? medicineID;
  MedicineDetails? medicinedetails;
  String? expirationDate;
  int? quantity;
  double? purchacePrice;

  Batches({
    this.barcode,
    required this.medicineID,
    required this.medicinedetails,
    required this.expirationDate,
    required this.quantity,
    required this.purchacePrice,
  });

  Map<String, dynamic> toJson() => {
        "barcode": barcode,
        "medicine_id": medicineID,
        "medicine": medicinedetails?.toJson(),
        "expiration_date": expirationDate,
        "quantity": quantity,
        "purchase_price": purchacePrice,
      };
}

class MedicineDetails {
  int? scientificNameID;
  ScienteficName? scienteficname;
  String? tradeName;
  String? manufacturerName;
  String? type;
  String? dose;

  MedicineDetails({
    required this.scientificNameID,
    required this.scienteficname,
    required this.tradeName,
    required this.manufacturerName,
    required this.type,
    required this.dose,
  });

  Map<String, dynamic> toJson() => {
        "scientific_name_id": scientificNameID,
        "scientific_name": scienteficname?.toJson(),
        "trade_name": tradeName,
        "manufacturer_name": manufacturerName,
        "type": type,
        "dose": dose,
      };
}

class ScienteficName {
  String? name;
  String? warnings;

  ScienteficName({required this.name, required this.warnings});

  Map<String, dynamic> toJson() => {
        "name": name,
        "warnings": warnings,
      };
}
