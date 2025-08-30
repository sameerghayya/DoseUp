class ExpiredMedicine {
  final int medicineId;
  final String scientificName;
  final String scientificNameWarnings;
  final String barcode;
  final String tradeName;
  final String manufacturerName;
  final String type;
  final String dose;
  final int availableQuantity;
  final double sellingPrice;
  final List<BatchInfo> batchesInfo;

  ExpiredMedicine({
    required this.medicineId,
    required this.scientificName,
    required this.scientificNameWarnings,
    required this.barcode,
    required this.tradeName,
    required this.manufacturerName,
    required this.type,
    required this.dose,
    required this.availableQuantity,
    required this.sellingPrice,
    required this.batchesInfo,
  });

  factory ExpiredMedicine.fromJson(Map<String, dynamic> json) {
    return ExpiredMedicine(
      medicineId: json['medicine_id'],
      scientificName: json['scientific_name'],
      scientificNameWarnings: json['scientific_name_warnings'],
      barcode: json['barcode'],
      tradeName: json['trade_name'],
      manufacturerName: json['manufacturer_name'],
      type: json['type'],
      dose: json['dose'],
      availableQuantity: json['available_quantity'],
      sellingPrice: (json['selling_price'] as num).toDouble(),
      batchesInfo: (json['batches_info'] as List).map((e) => BatchInfo.fromJson(e)).toList(),
    );
  }
}

class BatchInfo {
  final int batchId;
  final int purchaseInvoiceId;
  final int quantityOfBatch;
  final String expirationDate;
  final double purchasePrice;
  final String batchNumber;
  final int supplierId;
  final String supplierName;
  final String pharmacistPurchaserName;
  final String purchaseInvoiceDate;

  BatchInfo({
    required this.batchId,
    required this.purchaseInvoiceId,
    required this.quantityOfBatch,
    required this.expirationDate,
    required this.purchasePrice,
    required this.batchNumber,
    required this.supplierId,
    required this.supplierName,
    required this.pharmacistPurchaserName,
    required this.purchaseInvoiceDate,
  });

  factory BatchInfo.fromJson(Map<String, dynamic> json) {
    return BatchInfo(
      batchId: json['batch_id'],
      purchaseInvoiceId: json['purchase_invoice_id'],
      quantityOfBatch: json['quantity_of_batch'],
      expirationDate: json['expiration_date'],
      purchasePrice: (json['purchase_price'] as num).toDouble(),
      batchNumber: json['batch_number'],
      supplierId: json['supplier_id'],
      supplierName: json['supplier_name'],
      pharmacistPurchaserName: json['pharmacist_purchaser_name'],
      purchaseInvoiceDate: json['purchase_invoice_date'],
    );
  }
}
