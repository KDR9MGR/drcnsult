# DrConsult - Doctor Consultation App

A complete Flutter-based doctor consultation application with social feed, chat, and video consultation features.

## Features

### MVP Features ✅
- **Authentication**
  - Email/Password login
  - User registration
  - Profile management

- **User Types**
  - Free users (basic access)
  - Premium users (priority access)
  - Doctor profiles

- **Social Feed**
  - Blog posts
  - Short-form videos
  - Like, comment, share functionality
  - Premium content support

- **Chat System**
  - 1:1 doctor-patient messaging
  - Priority queue for premium users
  - Read receipts
  - Image sharing support

- **Consultation Booking**
  - Chat consultations
  - Audio call booking
  - Video call booking
  - Payment integration ready

- **User Profile**
  - Profile editing
  - Consultation history
  - Payment history
  - Premium upgrade option

## Project Structure

```
lib/
├── core/
│   ├── constants/       # App constants
│   ├── theme/           # App themes
│   ├── utils/           # Utility functions
│   └── widgets/         # Reusable widgets
├── data/
│   ├── models/          # Data models
│   ├── services/        # API & Payment services
│   └── repositories/    # Data repositories
├── features/
│   ├── auth/            # Authentication
│   ├── feed/            # Social feed
│   ├── chat/            # Messaging
│   ├── consultation/    # Consultations
│   ├── profile/         # User profile
│   └── home/            # Main navigation
└── routes/              # App routing
```

## Getting Started

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- Android Studio / VS Code
- iOS development setup (for iOS builds)

### Installation

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd drcnsult
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## Backend Integration

This app is designed to work with **any backend**. All API calls are abstracted and ready for integration.

### Setting Up Your Backend

1. **Update API Base URL**

   Edit `lib/core/constants/app_constants.dart`:
   ```dart
   static const String baseUrl = 'https://your-api.com';
   ```

2. **Implement API Service**

   The `ApiService` in `lib/data/services/api_service.dart` is ready to use. Just update the endpoints:

   ```dart
   // Example: Login
   final response = await apiService.post('auth/login', body: {
     'email': email,
     'password': password,
   });
   ```

3. **Authentication Provider**

   Update `lib/features/auth/domain/auth_provider.dart` to integrate with your auth API. Look for `TODO` comments.

### Backend API Endpoints Expected

```
POST   /auth/login           - User login
POST   /auth/signup          - User registration
GET    /auth/profile         - Get user profile
PUT    /auth/profile         - Update profile

GET    /posts                - Get feed posts
GET    /posts/:id            - Get post details
POST   /posts/:id/like       - Like a post
POST   /posts/:id/comment    - Comment on post

GET    /chats                - Get user chats
GET    /chats/:id/messages   - Get chat messages
POST   /chats/:id/messages   - Send message

GET    /consultations        - Get consultations
POST   /consultations        - Book consultation
PUT    /consultations/:id    - Update consultation

POST   /payments/create      - Create payment order
POST   /payments/verify      - Verify payment
```

## Integrating with Supabase

### Option 1: Using Supabase Auth

1. **Install Supabase package**
   ```bash
   flutter pub add supabase_flutter
   ```

2. **Initialize Supabase**
   ```dart
   // In main.dart
   await Supabase.initialize(
     url: 'YOUR_SUPABASE_URL',
     anonKey: 'YOUR_SUPABASE_ANON_KEY',
   );
   ```

3. **Update AuthProvider**
   ```dart
   // In auth_provider.dart
   final supabase = Supabase.instance.client;

   Future<bool> login(String email, String password) async {
     final response = await supabase.auth.signInWithPassword(
       email: email,
       password: password,
     );
     // Handle response
   }
   ```

### Option 2: Using REST API

Continue using the existing `ApiService` and point it to your Supabase REST API.

## Database Schema (Suggested)

### Users Table
```sql
CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  email VARCHAR UNIQUE NOT NULL,
  name VARCHAR NOT NULL,
  phone_number VARCHAR,
  profile_image VARCHAR,
  age INTEGER,
  gender VARCHAR,
  user_type VARCHAR DEFAULT 'free',
  medical_interests TEXT[],
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);
```

### Posts Table
```sql
CREATE TABLE posts (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  author_id UUID REFERENCES users(id),
  title VARCHAR NOT NULL,
  content TEXT,
  type VARCHAR NOT NULL,
  media_url VARCHAR,
  thumbnail_url VARCHAR,
  video_duration INTEGER,
  tags TEXT[],
  likes_count INTEGER DEFAULT 0,
  comments_count INTEGER DEFAULT 0,
  shares_count INTEGER DEFAULT 0,
  is_premium BOOLEAN DEFAULT false,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);
```

### Chats Table
```sql
CREATE TABLE chats (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES users(id),
  doctor_id UUID REFERENCES users(id),
  last_message TEXT,
  last_message_time TIMESTAMP,
  unread_count INTEGER DEFAULT 0,
  is_priority BOOLEAN DEFAULT false,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);
```

### Messages Table
```sql
CREATE TABLE messages (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  chat_id UUID REFERENCES chats(id),
  sender_id UUID REFERENCES users(id),
  receiver_id UUID REFERENCES users(id),
  content TEXT NOT NULL,
  type VARCHAR DEFAULT 'text',
  image_url VARCHAR,
  is_read BOOLEAN DEFAULT false,
  created_at TIMESTAMP DEFAULT NOW()
);
```

### Consultations Table
```sql
CREATE TABLE consultations (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES users(id),
  doctor_id UUID REFERENCES users(id),
  type VARCHAR NOT NULL,
  status VARCHAR DEFAULT 'pending',
  scheduled_at TIMESTAMP,
  started_at TIMESTAMP,
  ended_at TIMESTAMP,
  duration_minutes INTEGER NOT NULL,
  amount DECIMAL NOT NULL,
  is_paid BOOLEAN DEFAULT false,
  payment_id VARCHAR,
  notes TEXT,
  prescription TEXT,
  rating DECIMAL,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);
```

### Payments Table
```sql
CREATE TABLE payments (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES users(id),
  consultation_id UUID REFERENCES consultations(id),
  amount DECIMAL NOT NULL,
  status VARCHAR DEFAULT 'pending',
  method VARCHAR NOT NULL,
  transaction_id VARCHAR,
  order_id VARCHAR,
  receipt VARCHAR,
  failure_reason TEXT,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);
```

## Payment Integration

### Razorpay Integration

1. **Add Razorpay package**
   ```yaml
   dependencies:
     razorpay_flutter: ^1.3.6
   ```

2. **Implement PaymentService**

   See commented example in `lib/data/services/payment_service.dart`

3. **Backend Payment Flow**
   - Client requests order creation
   - Backend creates Razorpay order
   - Client opens Razorpay checkout
   - On success, verify signature on backend
   - Update consultation/payment status

### Stripe Integration

1. **Add Stripe package**
   ```yaml
   dependencies:
     flutter_stripe: ^10.1.1
   ```

2. **Follow similar flow** as Razorpay with Stripe APIs

## Video/Audio Call Integration

### Using Agora

1. **Add Agora package**
   ```yaml
   dependencies:
     agora_rtc_engine: ^6.3.0
   ```

2. **Get Agora App ID** from [Agora Console](https://console.agora.io/)

3. **Implement video call screen**
   ```dart
   // Example in consultation screen
   await agoraEngine.initialize(RtcEngineContext(
     appId: 'YOUR_AGORA_APP_ID',
   ));
   ```

### Using Stream Chat (Alternative)

```yaml
dependencies:
  stream_chat_flutter: ^7.0.0
```

## Push Notifications

### Using Firebase Cloud Messaging

1. **Add Firebase packages**
   ```yaml
   dependencies:
     firebase_core: ^2.24.0
     firebase_messaging: ^14.7.0
   ```

2. **Setup Firebase**
   ```bash
   flutterfire configure
   ```

3. **Handle notifications**
   ```dart
   FirebaseMessaging.onMessage.listen((RemoteMessage message) {
     // Handle notification
   });
   ```

## Environment Configuration

Create `.env` files for different environments:

```env
# .env.development
API_BASE_URL=http://localhost:3000
RAZORPAY_KEY=rzp_test_xxxxx
AGORA_APP_ID=xxxxx

# .env.production
API_BASE_URL=https://api.drconsult.com
RAZORPAY_KEY=rzp_live_xxxxx
AGORA_APP_ID=xxxxx
```

Use `flutter_dotenv` package to load environment variables.

## Testing

```bash
# Run tests
flutter test

# Run with coverage
flutter test --coverage
```

## Building for Production

### Android
```bash
flutter build apk --release
# or
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

## Key Features to Implement Next

1. **Real-time Chat**
   - Integrate WebSocket or Supabase Realtime
   - Message delivery status
   - Typing indicators

2. **Video Consultation**
   - Agora/Twilio integration
   - Screen sharing
   - Recording functionality

3. **Advanced Features**
   - AI chatbot for initial screening
   - Prescription management
   - Appointment reminders
   - Health records upload

4. **Premium Features**
   - Subscription management
   - Exclusive content
   - Priority support

## Security Considerations

- ✅ All API calls use HTTPS
- ✅ Auth tokens stored securely
- ✅ Input validation on all forms
- ⚠️ Implement rate limiting on backend
- ⚠️ Add medical data encryption
- ⚠️ HIPAA compliance for health data

## Performance Optimization

- ✅ Image caching with `cached_network_image`
- ✅ Lazy loading in lists
- ✅ State management with Provider
- ⚠️ Implement pagination for feeds
- ⚠️ Add offline support

## Troubleshooting

### Common Issues

1. **Build fails**
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

2. **Dependencies conflict**
   ```bash
   flutter pub upgrade
   ```

3. **iOS build issues**
   ```bash
   cd ios
   pod install
   cd ..
   flutter run
   ```

## Contributing

1. Fork the repository
2. Create your feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

This project is licensed under the MIT License.

## Support

For issues and questions:
- Create an issue on GitHub
- Email: support@drconsult.com

## Credits

Built with:
- Flutter
- Provider for state management
- GoRouter for navigation
- Google Fonts
- And many other amazing packages

---

**Note**: This is an MVP version. All TODOs in the code mark places where you need to integrate your specific backend logic.

Happy coding! 🚀
