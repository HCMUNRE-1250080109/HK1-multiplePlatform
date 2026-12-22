class Bike {
  final int id;
  final int subCategoryId;
  final String? frame;
  final String name;
  final String imageUrl;
  final double price;
  final String? fork;
  final String? drivetrain;
  final String? brakes;
  final String? wheels;
  final String? tires;
  final String? rearShock;
  Bike({
    required this.id,
    required this.subCategoryId,
    required this.fork,
    required this.drivetrain,
    required this.brakes,
    required this.wheels,
    required this.tires,
    required this.rearShock,
    required this.frame,
    required this.name,
    required this.imageUrl,
    required this.price,
  });
  factory Bike.fromMap(Map<String, dynamic> map) {
    return Bike(
      id: map['id'],
      subCategoryId: map['subCategoryId'],
      frame: map['frame'],
      name: map['name'],
      imageUrl: map['imageUrl'],
      price: map['price'],
      fork: map['fork'],
      drivetrain: map['drivetrain'],
      brakes: map['brakes'],
      wheels: map['wheels'],
      tires: map['tires'],
      rearShock: map['rearShock'],
    );
  }
}
