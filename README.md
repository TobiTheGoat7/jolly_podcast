
# jolly_podcast
A Podcast Player app
## How to Run
1. flutter pub get
2. flutter run

## State Management
- Riverpod (ProviderScope + FutureProvider + StateNotifier)

## Networking
- Dio with interceptor for token injection
- Secure token storage using flutter_secure_storage

## Features Implemented
- Login screen with API integration
- Token saved and reused
- Podcast list fetched from API
- Podcast player with just_audio
- Clean architecture with separation of concerns

## Assumptions
- API response format matches Swagger
- User always logs in before accessing podcasts

## If I Had More Time
- Implement better UI matching Figma
- Stylish Response toast
- Perfect the play controls

