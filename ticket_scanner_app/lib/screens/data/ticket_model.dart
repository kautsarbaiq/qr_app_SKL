class Ticket {
  final String id;
  final String title;
  final bool isRedeemed;

  Ticket({required this.id, required this.title, required this.isRedeemed});

  // Untuk mengubah data dari API (JSON) ke Object Flutter
  factory Ticket.fromJson(Map<String, dynamic> json) {
    return Ticket(
      id: json['id'],
      title: json['title'],
      isRedeemed: json['isRedeemed'] ?? false,
    );
  }
}