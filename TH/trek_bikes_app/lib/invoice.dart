class Invoice {
  final int id;
  final String memberId;
  final int statusId;
  final String? statusName;
  final DateTime? invoiceDate;
  final String? givenName;
  final String? surname;
  final double? total;
  Invoice({
    required this.id,
    required this.memberId,
    required this.statusId,
    this.statusName,
    required this.invoiceDate,
    this.givenName,
    this.surname,
    this.total,
  });
  factory Invoice.fromMap(Map<String, dynamic> map) {
    return Invoice(
      id: map['id'],
      memberId: map['memberId'],
      givenName: map.containsKey("givenName") ? map['givenName'] : null,
      surname: map.containsKey("surname") ? map['surname'] : null,
      total: map.containsKey("total") ? map['total'] : null,
      statusId: map['statusId'],
      statusName: map.containsKey("statusName") ? map["statusName"] : null,
      invoiceDate: map["invoiceDate"] != null
          ? DateTime.parse(map['invoiceDate'])
          : null,
    );
  }
  Map<String, Object?> toMap() {
    return {'id': id, 'memberId': memberId, 'statusId': statusId};
  }
}
