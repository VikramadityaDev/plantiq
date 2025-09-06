# 🌱 PlantIQ - Plant Disease Detection

PlantIQ is a Flutter application that helps farmers and gardeners identify plant leaf diseases.  
Users can upload a leaf image, and the app analyzes it with a trained ML model hosted on a backend server, then provides a diagnosis with treatment suggestions.

---

## Features
- Upload leaf image from gallery
- Real-time disease detection with confidence percentage
- Suggested treatments for detected diseases
- Clean UI
- API integration with backend (FastAPI/Django/Flask or Node.js)

---

## Project Structure

```
lib/
├── main.dart
├── screens/
│   └── home_screen.dart
├── widgets/
│   ├── scanning_overlay.dart
│   └── result_card.dart
└── services/
    └── api_service.dart
```

## Setup Instructions

1. Clone the Repository
```
git clone https://github.com/VikramadityaDev/plantiq.git
cd plantiq
```
2. Install Dependencies
```
flutter pub get
```
3. Configure Backend URL
   
In `services/api_service.dart`, update your baseURL with your backend server:
```
class ApiService {
  final String baseUrl = "https://your-backend-url.com";
}
```
4. Run the App
```
flutter run
```
## Backend Repository
The backend API is available here: [plant-disease-backend](https://github.com/VikramadityaDev/plant-disease-backend)

Make sure you set up and deploy the backend before running the app.

## Tech Stack

- Frontend: Flutter (Dart)
- Backend: FastAPI/Uvicorn (ASGI Server)
- ML Model: Convolutional Neural Network (CNN) trained on PlantVillage dataset.

## Contribution

Pull requests are welcome! For major changes, please open an issue first to discuss what you would like to change.