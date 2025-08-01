class Showpurchasesitem {
  final int medicineId;
  final String barcode;
  final String tradeName;
  final String dose;
  final int? quantityOfMedicine;
  final int batchId;
  final String batchNumber;
  final int quantityOfBatch;
  final double purchasePrice;
  final String expirationDate;

  Showpurchasesitem({
    required this.medicineId,
    required this.barcode,
    required this.tradeName,
    required this.dose,
    this.quantityOfMedicine,
    required this.batchId,
    required this.batchNumber,
    required this.quantityOfBatch,
    required this.purchasePrice,
    required this.expirationDate,
  });

  factory Showpurchasesitem.fromJson(Map<String, dynamic> json) {
    return Showpurchasesitem(
      medicineId: json['medicine_id'],
      barcode: json['barcode'],
      tradeName: json['trade_name'],
      dose: json['dose'],
      quantityOfMedicine: json['quantity_of_medicine'],
      batchId: json['batch_id'],
      batchNumber: json['batch_number'],
      quantityOfBatch: json['quantity_of_batch'],
      purchasePrice: json['purchase_price'].toDouble(),
      expirationDate: json['expiration_date'],
    );
  }
}

class ShowPurchases {
  final int id;
  final String user;
  final String supplier;
  final List<Showpurchasesitem> items;
  final String invoiceNumber;
  final String date;
  final double totalPrice;

  ShowPurchases({
    required this.id,
    required this.user,
    required this.supplier,
    required this.items,
    required this.invoiceNumber,
    required this.date,
    required this.totalPrice,
  });

  factory ShowPurchases.fromJson(Map<String, dynamic> json) {
    return ShowPurchases(
      id: json['id'],
      user: json['user'],
      supplier: json['supplier'],
      items: (json['items'] as List).map((item) => Showpurchasesitem.fromJson(item)).toList(),
      invoiceNumber: json['invoice_number'],
      date: json['date'],
      totalPrice: json['total_price'].toDouble(),
    );
  }
}
