class Sale {
  final String id;
  final String itemId;
  final int quantity;
  final double amount;
  final DateTime date;

  Sale({
    required this.id,
    required this.itemId,
    required this.quantity,
    required this.amount,
    required this.date,
  });
}