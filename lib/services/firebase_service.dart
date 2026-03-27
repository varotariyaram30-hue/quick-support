import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import '../models/ticket_model.dart';

class FirebaseService {
  Future<List<UserModel>> getCustomers() async {
    try {
      final querySnapshot = await _firestore
          .collection('users')
          .where('role', isEqualTo: 'customer')
          .get();

      return querySnapshot.docs
          .map((doc) => UserModel.fromMap(doc.data(), doc.id))
          .toList();
    } catch (e) {
      throw Exception('Error fetching customers: $e');
    }
  }

  static final FirebaseService _instance = FirebaseService._internal();

  factory FirebaseService() {
    return _instance;
  }

  FirebaseService._internal();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // User Collection Operations
  Future<void> createUser(UserModel user) async {
    try {
      await _firestore.collection('users').doc(user.userId).set(user.toMap());
    } catch (e, stack) {
      print('FIRESTORE ERROR: $e');
      print(stack);
      rethrow;
    }
  }

  Future<UserModel?> getUser(String userId) async {
    try {
      final doc = await _firestore.collection('users').doc(userId).get();
      if (doc.exists) {
        return UserModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }
      return null;
    } catch (e) {
      throw Exception('Error fetching user: $e');
    }
  }

  Future<void> updateUser(UserModel user) async {
    try {
      await _firestore
          .collection('users')
          .doc(user.userId)
          .update(user.toMap());
    } catch (e) {
      throw Exception('Error updating user: $e');
    }
  }

  // Ticket Collection Operations
  Future<String> createTicket(TicketModel ticket) async {
    try {
      final docRef = await _firestore.collection('tickets').add(ticket.toMap());
      return docRef.id;
    } catch (e) {
      throw Exception('Error creating ticket: $e');
    }
  }

  Future<TicketModel?> getTicket(String ticketId) async {
    try {
      final doc = await _firestore.collection('tickets').doc(ticketId).get();
      if (doc.exists) {
        return TicketModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }
      return null;
    } catch (e) {
      throw Exception('Error fetching ticket: $e');
    }
  }

  Future<void> updateTicket(TicketModel ticket) async {
    try {
      await _firestore
          .collection('tickets')
          .doc(ticket.ticketId)
          .update(ticket.toMap());
    } catch (e) {
      throw Exception('Error updating ticket: $e');
    }
  }

  Future<List<TicketModel>> getTicketsByUser(String userId) async {
    try {
      final querySnapshot = await _firestore
          .collection('tickets')
          .where('createdBy', isEqualTo: userId)
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => TicketModel.fromMap(doc.data(), doc.id))
          .toList();
    } catch (e) {
      throw Exception('Error fetching user tickets: $e');
    }
  }

  Future<List<TicketModel>> getTicketsByAgent(String agentId) async {
    try {
      final querySnapshot = await _firestore
          .collection('tickets')
          .where('assignedTo', isEqualTo: agentId)
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => TicketModel.fromMap(doc.data(), doc.id))
          .toList();
    } catch (e) {
      throw Exception('Error fetching agent tickets: $e');
    }
  }

  Future<List<TicketModel>> getAllTickets() async {
    try {
      final querySnapshot = await _firestore
          .collection('tickets')
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => TicketModel.fromMap(doc.data(), doc.id))
          .toList();
    } catch (e) {
      throw Exception('Error fetching all tickets: $e');
    }
  }

  // Stream operations
  Stream<List<TicketModel>> getTicketsStream(String userId, String role) {
    try {
      if (role == 'admin') {
        return _firestore
            .collection('tickets')
            .orderBy('createdAt', descending: true)
            .snapshots()
            .map((snapshot) => snapshot.docs
                .map((doc) => TicketModel.fromMap(doc.data(), doc.id))
                .toList());
      } else if (role == 'agent') {
        return _firestore
            .collection('tickets')
            .where('assignedTo', isEqualTo: userId)
            .orderBy('createdAt', descending: true)
            .snapshots()
            .map((snapshot) => snapshot.docs
                .map((doc) => TicketModel.fromMap(doc.data(), doc.id))
                .toList());
      } else {
        return _firestore
            .collection('tickets')
            .where('createdBy', isEqualTo: userId)
            .orderBy('createdAt', descending: true)
            .snapshots()
            .map((snapshot) => snapshot.docs
                .map((doc) => TicketModel.fromMap(doc.data(), doc.id))
                .toList());
      }
    } catch (e) {
      throw Exception('Error fetching tickets stream: $e');
    }
  }

  Future<List<UserModel>> getAgents() async {
    try {
      final querySnapshot = await _firestore
          .collection('users')
          .where('role', isEqualTo: 'agent')
          .get();

      return querySnapshot.docs
          .map((doc) => UserModel.fromMap(doc.data(), doc.id))
          .toList();
    } catch (e) {
      throw Exception('Error fetching agents: $e');
    }
  }
}
