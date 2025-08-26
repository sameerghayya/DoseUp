class MedicineDetail {
  final int medicineId;
  final String scientificName;
  final String barcode;
  final String tradeName;
  final String manufacturerName;
  final String type;
  final String dose;
  final int batchId;
  final String batchNumber;
  final int quantity;
  final double purchasePrice;
  final String expirationDate;

  MedicineDetail({
    required this.medicineId,
    required this.scientificName,
    required this.barcode,
    required this.tradeName,
    required this.manufacturerName,
    required this.type,
    required this.dose,
    required this.batchId,
    required this.batchNumber,
    required this.quantity,
    required this.purchasePrice,
    required this.expirationDate,
  });

  factory MedicineDetail.fromJson(Map<String, dynamic> json) {
    return MedicineDetail(
      medicineId: json['medicine_id'],
      scientificName: json['scientific_name'],
      barcode: json['barcode'],
      tradeName: json['trade_name'],
      manufacturerName: json['manufacturer_name'],
      type: json['type'],
      dose: json['dose'],
      batchId: json['batch_id'],
      batchNumber: json['batch_number'],
      quantity: json['quantity'],
      purchasePrice: (json['purchase_price'] as num).toDouble(),
      expirationDate: json['expiration_date'],
    );
  }
}

class PurchaseDetail {
  final int id;
  final String user;
  final String supplier;
  final String invoiceNumber;
  final String date;
  final double totalPrice;
  final List<MedicineDetail> medicineDetails;

  PurchaseDetail({
    required this.id,
    required this.user,
    required this.supplier,
    required this.invoiceNumber,
    required this.date,
    required this.totalPrice,
    required this.medicineDetails,
  });

  factory PurchaseDetail.fromJson(Map<String, dynamic> json) {
    var meds = (json['medicine_details'] as List).map((e) => MedicineDetail.fromJson(e)).toList();

    return PurchaseDetail(
      id: json['id'],
      user: json['user'],
      supplier: json['supplier'],
      invoiceNumber: json['invoice_number'],
      date: json['date'],
      totalPrice: (json['total_price'] as num).toDouble(),
      medicineDetails: meds,
    );
  }
}
