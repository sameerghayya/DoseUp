class SaleInvoice {
  final int invoiceId;
  final String user;
  final String invoiceNumber;
  final String date;
  final List<SaleItem> items;
  final double totalPrice;

  SaleInvoice({
    required this.invoiceId,
    required this.user,
    required this.invoiceNumber,
    required this.date,
    required this.items,
    required this.totalPrice,
  });

  factory SaleInvoice.fromJson(Map<String, dynamic> json) {
    return SaleInvoice(
      invoiceId: json['invoice_id'],
      user: json['user'],
      invoiceNumber: json['invoice_number'],
      date: json['date'],
      items: (json['items'] as List).map((item) => SaleItem.fromJson(item)).toList(),
      totalPrice: (json['total_price'] as num).toDouble(),
    );
  }
}

class SaleItem {
  final int itemId;
  final int batchId;
  final String medicine;
  final String expirationDate;
  final int quantity;
  final double unitPrice;
  final double subtotal;

  SaleItem({
    required this.itemId,
    required this.batchId,
    required this.medicine,
    required this.expirationDate,
    required this.quantity,
    required this.unitPrice,
    required this.subtotal,
  });

  factory SaleItem.fromJson(Map<String, dynamic> json) {
    return SaleItem(
      itemId: json['item_id'],
      batchId: json['batch_id'],
      medicine: json['medicine'],
      expirationDate: json['expiration_date'],
      quantity: json['quantity'],
      unitPrice: (json['unit_price'] as num).toDouble(),
      subtotal: (json['subtotal'] as num).toDouble(),
    );
  }
}
