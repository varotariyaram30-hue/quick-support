# Service Request & Ticketing System

A complete Flutter MVC application for managing service tickets with role-based access control (Admin, Agent, Customer). Powered by Firebase.

## Features

✅ **Authentication**
- User registration (Customers only)
- Email/Password login
- Role-based access control

✅ **Customer Dashboard**
- Create service tickets
- View ticket history
- Track ticket status
- Read-only ticket details

✅ **Agent Dashboard**
- View assigned tickets
- Update ticket status
- Add status notes
- Filter by status

✅ **Admin Dashboard**
- View all tickets
- Assign tickets to agents
- Manage ticket status
- Add new agents
- Filter tickets by status

✅ **Database**
- Real-time Firestore integration
- Cloud-based ticket management
- Timestamp tracking

## Project Structure

```
lib/
├── main.dart                          # App entry point
├── firebase_options.dart              # Firebase configuration
├── models/                            # Data models
│   ├── user_model.dart
│   └── ticket_model.dart
├── views/                             # UI screens
│   ├── common/
│   │   ├── splash_screen.dart
│   │   ├── login_screen.dart
│   │   └── register_screen.dart
│   ├── customer/
│   │   ├── customer_dashboard.dart
│   │   ├── create_ticket_screen.dart
│   │   └── ticket_detail_screen.dart
│   ├── agent/
│   │   ├── agent_dashboard.dart
│   │   └── ticket_detail_screen.dart
│   └── admin/
│       ├── admin_dashboard.dart
│       ├── ticket_management_screen.dart
│       └── add_agent_screen.dart
├── controllers/                       # Business logic
│   ├── auth_controller.dart
│   ├── ticket_controller.dart
│   └── user_controller.dart
├── services/                          # Firebase services
│   ├── firebase_service.dart
│   └── auth_service.dart
├── widgets/                           # Reusable widgets
│   ├── ticket_card.dart
│   ├── status_chip.dart
│   └── priority_badge.dart
└── utils/
    ├── constants.dart
    └── theme.dart
```

## Getting Started

### Prerequisites
- Flutter SDK 3.0+
- Dart 3.0+
- Firebase account
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd ticketing_system
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase**
   - Create a new Firebase project at [Firebase Console](https://console.firebase.google.com)
   - Enable Authentication (Email/Password)
   - Create a Firestore database
   - Download the `google-services.json` file
   - Place it in `android/app/` directory

4. **Update Firebase configuration**
   - Edit `lib/firebase_options.dart`
   - Replace placeholders with your Firebase project credentials

5. **Run the app**
   ```bash
   flutter run
   ```

## Firebase Setup

### Collections Structure

**users**
- userId (Document ID)
- name: String
- email: String
- role: String (admin/agent/customer)
- createdAt: Timestamp

**tickets**
- ticketId (Document ID)
- title: String
- description: String
- priority: String (low/medium/high)
- status: String (open/in_progress/resolved/closed)
- statusNote: String
- createdBy: String (userId)
- assignedTo: String (userId or null)
- createdAt: Timestamp
- updatedAt: Timestamp

## Usage

### Customer Workflow
1. Register a new account
2. Login with credentials
3. Create a new ticket
4. View ticket status in dashboard
5. Receive updates on ticket progress

### Agent Workflow
1. Receive ticket assignment from admin
2. View assigned tickets
3. Update ticket status
4. Add notes for customers
5. Mark tickets as resolved/closed

### Admin Workflow
1. Login with admin credentials
2. View all tickets in the system
3. Assign tickets to agents
4. Monitor ticket progress
5. Add new agents to the system

## Color Scheme

- **Primary**: #4F46E5 (Indigo)
- **Secondary**: #06B6D4 (Cyan)
- **Background**: #F9FAFB (Light Gray)
- **Success**: #10B981 (Green)
- **Warning**: #F59E0B (Amber)
- **Error**: #F87171 (Red)

## Status Colors

- **Open**: Blue (#3B82F6)
- **In Progress**: Amber (#F59E0B)
- **Resolved**: Purple (#8B5CF6)
- **Closed**: Gray (#6B7280)

## Priority Colors

- **Low**: Green (#10B981)
- **Medium**: Amber (#F59E0B)
- **High**: Red (#F87171)

## Dependencies

- `firebase_core`: Firebase initialization
- `firebase_auth`: Authentication
- `cloud_firestore`: Database
- `provider`: State management
- `google_fonts`: Beautiful fonts
- `intl`: Internationalization
- `uuid`: Unique ID generation

## Architecture

### MVC Pattern
- **Models**: Data structures (UserModel, TicketModel)
- **Views**: UI screens with widgets
- **Controllers**: Business logic and state management

### Separation of Concerns
- **Services**: Firebase operations (FirebaseService, AuthService)
- **Controllers**: Business logic (AuthController, TicketController, UserController)
- **Widgets**: Reusable UI components

## Testing

Create test accounts:

**Admin Account**
- Email: admin@example.com
- Password: password123
- (Must be created in Firestore with role: "admin")

**Agent Account**
- Email: agent@example.com
- Password: password123
- (Created via Admin Dashboard)

**Customer Account**
- Email: customer@example.com
- Password: password123
- (Created via Registration)

## Troubleshooting

### Firebase Connection Issues
- Check internet connection
- Verify Firebase credentials in `firebase_options.dart`
- Ensure Firestore database is active
- Check Firebase security rules

### Build Issues
```bash
flutter clean
flutter pub get
flutter run
```

### Common Errors
- **"No auth instance"**: Ensure Firebase is initialized in main.dart
- **"Firestore permission denied"**: Check Firebase security rules
- **"Plugin not found"**: Run `flutter pub get` again

## Future Enhancements

- [ ] Push notifications
- [ ] Ticket attachments
- [ ] Ticket comments/discussions
- [ ] Rating/feedback system
- [ ] Advanced analytics dashboard
- [ ] Export reports
- [ ] Multi-language support
- [ ] Dark theme support
- [ ] Offline mode

## License

This project is open source and available under the MIT License.

## Support

For issues, questions, or suggestions, please create an issue in the repository.

---

**Built with ❤️ using Flutter & Firebase**
