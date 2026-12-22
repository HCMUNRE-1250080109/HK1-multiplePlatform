class InvoiceDetails {
  final int invoiceId;
  final int bikeId;
  final String? BikeName;
  final String? imageUrl;
  final int quantity;
  final double price;

  InvoiceDetails({
    required this.invoiceId,
    required this.bikeId,
    required this.BikeName,
    required this.imageUrl,
    required this.quantity,
    required this.price,
  });
  factory InvoiceDetails.fromMap(Map<String, dynamic> map) {
    return InvoiceDetails(
      invoiceId: map['invoiceId'],
      bikeId: map['bikeId'],
      BikeName: map.containsKey("bikeName") ? map['bikeName'] : null,
      imageUrl: map.containsKey("imageUrl") ? map['imageUrl'] : null,
      quantity: map['quantity'],
      price: map['price'],
    );
  }
}
