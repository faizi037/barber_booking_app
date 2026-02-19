# Barber Booking App

A modern, full-featured Barber Booking Application built with Flutter. This app provides a seamless user experience for browsing services, selecting dates and time slots, and processing secure payments via Stripe. It leverages Firebase Authentication for secure user management and Cloud Firestore for real-time data synchronization.

## 🚀 Features

-   **User Authentication**: Secure login and signup using Firebase Authentication (Email/Password & Google Sign-In).
-   **Service Browsing**: clean and intuitive UI to browse various barber services.
-   **Appointment Booking**: Easy-to-use calendar and time slot picker for scheduling appointments.
-   **Secure Payments**: Integrated Stripe payment gateway for safe and reliable transactions.
-   **Real-time Updates**: Powered by Cloud Firestore to ensure booking availability is updated instantly.
-   **User Profile**: Manage personal details and view booking history.

## 🛠️ Tech Stack

-   **Frontend**: Flutter (Dart)
-   **Backend (Database & Auth)**: Firebase (Firestore, Authentication)
-   **Payments**: Stripe (with a Node.js backend server)
-   **State Management**: Native Flutter state management & Shared Preferences
-   **Utilities**: `flutter_dotenv` for environment security, `intl` for date formatting.

## 📂 Project Structure

-   `lib/`: Main Flutter application code.
    -   `pages/`: UI screens (Home, Booking, Login, etc.).
    -   `services/`: Business logic (Auth, Database, SharedPrefs).
-   `stripe_server/`: Node.js server for handling Stripe payment intents.
-   `assets/`: Images and fonts used in the app.

## ⚙️ Getting Started

Follow these steps to set up the project locally.

### Prerequisites

-   [Flutter SDK](https://flutter.dev/docs/get-started/install) installed.
-   [Node.js](https://nodejs.org/) installed (for the Stripe server).
-   A Firebase project set up.
-   A Stripe account for API keys.

### Installation

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/faizi037/barber_booking_app.git
    cd barber_app
    ```

2.  **Install Flutter dependencies:**
    ```bash
    flutter pub get
    ```

3.  **Setup Firebase:**
    -   Add your `google-services.json` file (for Android) to `android/app/`.
    -   Add your `GoogleService-Info.plist` file (for iOS) to `ios/Runner/`.

4.  **Setup Environment Variables:**
    -   Create a `.env` file in the root directory.
    -   Add your Stripe publishable key and secret key (if applicable):
        ```env
        STRIPE_PUBLISHABLE_KEY=pk_test_...
        STRIPE_SECRET_KEY=sk_test_...
        ```

5.  **Setup Stripe Server:**
    Navigate to the server directory and install dependencies:
    ```bash
    cd stripe_server
    npm install
    ```
    Start the server:
    ```bash
    node server.js
    ```

6.  **Run the App:**
    Return to the root directory and run the Flutter app:
    ```bash
    flutter run
    ```

## 📸 Screenshots

*(Add your app screenshots here)*

## 📄 License

This project is licensed under the MIT License.
