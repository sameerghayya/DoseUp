class Medicine {
  String barcode;
  int quantity;
  int? batchId;

  Medicine({
    required this.barcode,
    required this.quantity,
    this.batchId,
  });

  Map<String, dynamic> toJson() {
    return {
      "barcode": barcode,
      "quantity": quantity,
      "batch_id": batchId,
    };
  }
}
