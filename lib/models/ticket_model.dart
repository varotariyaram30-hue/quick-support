import 'package:cloud_firestore/cloud_firestore.dart';

class TicketModel {
  final String ticketId;
  final String title;
  final String description;
  final String priority;
  final String status;
  final String statusNote;
  final String createdBy;
  final String? assignedTo;
  final DateTime createdAt;
  final DateTime updatedAt;

  TicketModel({
    required this.ticketId,
    required this.title,
    required this.description,
    required this.priority,
    required this.status,
    required this.statusNote,
    required this.createdBy,
    this.assignedTo,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TicketModel.fromMap(Map<String, dynamic> data, String id) {
    return TicketModel(
      ticketId: id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      priority: data['priority'] ?? 'medium',
      status: data['status'] ?? 'open',
      statusNote: data['statusNote'] ?? '',
      createdBy: data['createdBy'] ?? '',
      assignedTo: data['assignedTo'],
      createdAt: data['createdAt'] != null
          ? (data['createdAt'] as dynamic).toDate()
          : DateTime.now(),
      updatedAt: data['updatedAt'] != null
          ? (data['updatedAt'] as dynamic).toDate()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'ticketId': ticketId,
      'title': title,
      'description': description,
      'priority': priority,
      'status': status,
      'statusNote': statusNote,
      'createdBy': createdBy,
      'assignedTo': assignedTo,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  TicketModel copyWith({
    String? ticketId,
    String? title,
    String? description,
    String? priority,
    String? status,
    String? statusNote,
    String? createdBy,
    String? assignedTo,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TicketModel(
      ticketId: ticketId ?? this.ticketId,
      title: title ?? this.title,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      statusNote: statusNote ?? this.statusNote,
      createdBy: createdBy ?? this.createdBy,
      assignedTo: assignedTo ?? this.assignedTo,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
