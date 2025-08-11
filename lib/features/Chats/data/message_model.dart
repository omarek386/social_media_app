import 'package:cloud_firestore/cloud_firestore.dart';
import '../domain/entities/message.dart';

class MessageModel {
  final String message;
  final String senderName;
  final String senderEmail;
  final String senderImage;
  final String receiverName;
  final String receiverEmail;
  final String receiverImage;
  final DateTime timestamp;

  MessageModel({
    required this.message,
    required this.senderName,
    required this.senderEmail,
    required this.receiverImage,
    required this.senderImage,
    required this.receiverName,
    required this.receiverEmail,
    required this.timestamp,
  });

  factory MessageModel.fromJson(json) {
    return MessageModel(
      message: json['message'],
      receiverImage: json['receiverImage'],
      senderName: json['senderName'],
      senderEmail: json['senderEmail'],
      senderImage: json['senderImage'],
      receiverName: json['receiverName'],
      receiverEmail: json['receiverEmail'],
      timestamp: (json['timestamp'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'senderName': senderName,
      'senderEmail': senderEmail,
      'receiverImage': receiverImage,
      'senderImage': senderImage,
      'receiverName': receiverName,
      'receiverEmail': receiverEmail,
      'timestamp': timestamp,
    };
  }

  Message toEntity() => Message(
        message: message,
        senderName: senderName,
        senderEmail: senderEmail,
        senderImage: senderImage,
        receiverName: receiverName,
        receiverEmail: receiverEmail,
        receiverImage: receiverImage,
        timestamp: timestamp,
      );
}
