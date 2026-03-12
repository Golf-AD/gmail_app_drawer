class Email {
  final String sender;
  final String subject;
  final String body;
  bool isFavorite;

  Email({
    required this.sender,
    required this.subject,
    required this.body,
    this.isFavorite = false,
  });
}

