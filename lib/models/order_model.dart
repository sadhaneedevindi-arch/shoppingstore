class OrderModel {
  final String userEmail;
  final String address;
  final double total;
  final List items;
  final String date;

  OrderModel ({
    required this.userEmail,
    required this.address,
    required this.total,
    required this.items,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'userEmail': userEmail,
      'address': address,
      'total': total,
      'items': items,
      'date': date,
    };
  }
}