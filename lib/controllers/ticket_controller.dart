import 'package:flutter/material.dart';
import '../models/ticket_model.dart';
import '../models/user_model.dart';
import '../services/firebase_service.dart';
import 'package:uuid/uuid.dart';

class TicketController extends ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();

  List<TicketModel> _tickets = [];
  List<TicketModel> _filteredTickets = [];
  List<UserModel> _agents = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<TicketModel> get tickets =>
      _filteredTickets.isEmpty ? _tickets : _filteredTickets;
  List<UserModel> get agents => _agents;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadTickets(String userId, String userRole) async {
    print('Loading tickets for userId: $userId, userRole: $userRole');
    try {
      _isLoading = true;
      notifyListeners();

      if (userRole == 'admin') {
        _tickets = await _firebaseService.getAllTickets();
      } else if (userRole == 'agent') {
        _tickets = await _firebaseService.getTicketsByAgent(userId);
      } else {
        _tickets = await _firebaseService.getTicketsByUser(userId);
      }

      _errorMessage = null;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> createTicket({
    required String title,
    required String description,
    required String priority,
    required String userId,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      final ticket = TicketModel(
        ticketId: const Uuid().v4(),
        title: title,
        description: description,
        priority: priority,
        status: 'open',
        statusNote: '',
        createdBy: userId,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      final ticketId = await _firebaseService.createTicket(ticket);
      _tickets.add(ticket);

      _isLoading = false;
      notifyListeners();
      return ticketId;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return null;
    }
  }

  Future<bool> updateTicketStatus({
    required String ticketId,
    required String status,
    required String statusNote,
  }) async {
    try {
      print('Updating ticket status: ticketId=$ticketId, status=$status');
      _isLoading = true;
      notifyListeners();

      TicketModel? ticket;
      try {
        ticket = _tickets.firstWhere((t) => t.ticketId == ticketId);
      } catch (_) {
        // fallback: fetch from Firestore if not found locally
        ticket = await _firebaseService.getTicket(ticketId);
      }
      if (ticket == null) throw Exception('Ticket not found');

      final updatedTicket = ticket.copyWith(
        status: status,
        statusNote: statusNote,
        updatedAt: DateTime.now(),
      );

      await _firebaseService.updateTicket(updatedTicket);

      final index = _tickets.indexWhere((t) => t.ticketId == ticketId);
      if (index != -1) {
        _tickets[index] = updatedTicket;
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> assignTicket({
    required String ticketId,
    required String agentId,
  }) async {
    try {
      print('Assigning ticket: ticketId=$ticketId to agentId=$agentId');
      _isLoading = true;
      notifyListeners();

      TicketModel? ticket;
      try {
        ticket = _tickets.firstWhere((t) => t.ticketId == ticketId);
      } catch (_) {
        // fallback: fetch from Firestore if not found locally
        ticket = await _firebaseService.getTicket(ticketId);
      }
      if (ticket == null) throw Exception('Ticket not found');

      final updatedTicket = ticket.copyWith(
        assignedTo: agentId,
        status: 'in_progress',
        updatedAt: DateTime.now(),
      );

      await _firebaseService.updateTicket(updatedTicket);

      final index = _tickets.indexWhere((t) => t.ticketId == ticketId);
      if (index != -1) {
        _tickets[index] = updatedTicket;
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> loadAgents() async {
    try {
      print('Loading agents...');
      _agents = await _firebaseService.getAgents();
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  void filterTickets(String status) {
    if (status.isEmpty) {
      _filteredTickets = [];
    } else {
      _filteredTickets =
          _tickets.where((ticket) => ticket.status == status).toList();
    }
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
