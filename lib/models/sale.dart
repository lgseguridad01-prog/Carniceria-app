class Sale {
  final String id;
  final List<SaleItem> items;
  final double totalAmount;
  final String paymentMethod; // 'cash', 'card', 'check'
  final DateTime saleDate;
  final String? customerName;
  final String notes;

  Sale({
    required this.id,
    required this.items,
    required this.totalAmount,
    required this.paymentMethod,
    required this.saleDate,
    this.customerName,
    this.notes = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'items': items.map((item) => item.toMap()).toList(),
      'totalAmount': totalAmount,
      'paymentMethod': paymentMethod,
      'saleDate': saleDate.toIso8601String(),
      'customerName': customerName,
      'notes': notes,
    };
  }

  factory Sale.fromMap(Map<String, dynamic> map) {
    return Sale(
      id: map['id'],
      items: List<SaleItem>.from(
        (map['items'] as List).map((item) => SaleItem.fromMap(item)),
      ),
      totalAmount: map['totalAmount'],
      paymentMethod: map['paymentMethod'],
      saleDate: DateTime.parse(map['saleDate']),
      customerName: map['customerName'],
      notes: map['notes'] ?? '',
    );
  }
}

class SaleItem {
  final String productId;
  final String productName;
  final double quantity;
  final double unitPrice;
  final double subtotal;

  SaleItem({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.unitPrice,
    required this.subtotal,
  });

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'productName': productName,
      'quantity': quantity,
      'unitPrice': unitPrice,
      'subtotal': subtotal,
    };
  }

  factory SaleItem.fromMap(Map<String, dynamic> map) {
    return SaleItem(
      productId: map['productId'],
      productName: map['productName'],
      quantity: map['quantity'],
      unitPrice: map['unitPrice'],
      subtotal: map['subtotal'],
    );
  }
}
