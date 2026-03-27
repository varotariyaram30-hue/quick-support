class AppConstants {
  // App Info
  static const String appName = 'Ticketing System';
  static const String appVersion = '1.0.0';

  // User Roles
  static const String roleAdmin = 'admin';
  static const String roleAgent = 'agent';
  static const String roleCustomer = 'customer';

  // Ticket Status
  static const String statusOpen = 'open';
  static const String statusInProgress = 'in_progress';
  static const String statusResolved = 'resolved';
  static const String statusClosed = 'closed';

  // Ticket Priority
  static const String priorityLow = 'low';
  static const String priorityMedium = 'medium';
  static const String priorityHigh = 'high';

  // Status List
  static const List<String> statusList = [
    statusOpen,
    statusInProgress,
    statusResolved,
    statusClosed,
  ];

  // Priority List
  static const List<String> priorityList = [
    priorityLow,
    priorityMedium,
    priorityHigh,
  ];

  // Error Messages
  static const String errorEmptyEmail = 'Email cannot be empty';
  static const String errorInvalidEmail = 'Please enter a valid email';
  static const String errorEmptyPassword = 'Password cannot be empty';
  static const String errorEmptyName = 'Name cannot be empty';
  static const String errorPasswordTooShort = 'Password must be at least 6 characters';
  static const String errorEmptyTitle = 'Title cannot be empty';
  static const String errorEmptyDescription = 'Description cannot be empty';

  // Success Messages
  static const String successTicketCreated = 'Ticket created successfully';
  static const String successTicketUpdated = 'Ticket updated successfully';
  static const String successLoggedOut = 'Logged out successfully';
}
