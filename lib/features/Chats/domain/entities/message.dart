class Message {
  final String message;
  final String senderName;
  final String senderEmail;
  final String senderImage;
  final String receiverName;
  final String receiverEmail;
  final String receiverImage;
  final DateTime timestamp;

  const Message({
    required this.message,
    required this.senderName,
    required this.senderEmail,
    required this.senderImage,
    required this.receiverName,
    required this.receiverEmail,
    required this.receiverImage,
    required this.timestamp,
  });
}
