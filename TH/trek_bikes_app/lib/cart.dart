class Cart {
  final int? id;
  final String memberId;
  final int bikeId;
  final int quantity;
  final String? bikeName;
  final String? imageUrl;
  final double? price;
  Cart({
    this.id,
    required this.memberId,
    required this.bikeId,
    required this.quantity,
    this.bikeName,
    this.imageUrl,
    this.price,
  });
  factory Cart.fromMap(Map<String, dynamic> map) {
    return Cart(
      id: map['id'],
      memberId: map['memberId'],
      bikeId: map['bikeId'],
      quantity: map['quantity'],
      bikeName: map.containsKey('bikeName') ? map['bikeName'] : null,
      imageUrl: map.containsKey('imageUrl') ? map['imageUrl'] : null,
      price: map.containsKey('price') ? map['price'] : null,
    );
  }
  Map<String, Object?> toMap() {
    return {
      'id': id,
      'memberId': memberId,
      'bikeId': bikeId,
      'quantity': quantity,
    };
  }
}
