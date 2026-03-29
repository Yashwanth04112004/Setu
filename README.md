 # 🌿 EcoConnect - Bridging Natural Waste Producers with Industries

<div align="center">

![EcoConnect Banner](https://img.shields.io/badge/EcoConnect-Sustainability-green?style=for-the-badge)

**Connecting Natural Waste Producers with Industries for a Circular Economy**

[![Flutter](https://img.shields.io/badge/Flutter-3.9+-blue?logo=flutter)](https://flutter.dev)
[![Firebase](https://img.shields.io/badge/Firebase-Enabled-orange?logo=firebase)](https://firebase.google.com)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web-lightgrey)]()
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

</div>

---

## 📋 Table of Contents

- [About](#-about)
- [Features](#-features)
- [Tech Stack](#-tech-stack)
- [Architecture](#-architecture)
- [Getting Started](#-getting-started)
  - [Prerequisites](#prerequisites)
  - [Installation](#installation)
  - [Firebase Configuration](#firebase-configuration)
  - [Google Sign-In Setup](#google-sign-in-setup)
- [Usage](#-usage)
- [Screenshots](#-screenshots)
- [Project Structure](#-project-structure)
- [Security Features](#-security-features)
- [Contributing](#-contributing)
- [License](#-license)

---

## 🌍 About

**EcoConnect** is a revolutionary digital marketplace designed to bridge the gap between natural waste producers (such as farmers and dealers) and industries that can utilize these materials. Our platform facilitates the seamless exchange of agricultural residues and other natural waste products, promoting sustainability and circular economy principles.

### The Problem We Solve

Every year, tons of natural waste like rice husks, nut shells, and crop residues are burned or discarded, causing environmental harm. Meanwhile, industries seek sustainable raw materials but lack direct access to suppliers. EcoConnect eliminates this information asymmetry.

### Our Solution

A comprehensive mobile and web application that:
- Enables producers to list available waste materials
- Allows industries to browse, request samples, and place orders
- Provides secure messaging between parties
- Tracks order status and delivery
- Ensures transparency throughout the transaction process

---

## ✨ Features

### 🔐 Authentication & User Management

#### **Email/Password Authentication**
- ✅ **Smart Email Validation**: Detects and corrects common typos (e.g., "gmal.com" → "Did you mean gmail.com?")
- ✅ **Format Verification**: Ensures proper email format before submission
- ✅ **Password Security**: Minimum 6-character requirement with visibility toggle
- ✅ **Forgot Password**: Secure password reset via email

#### **Google Sign-In Integration** ⭐
- ✅ **One-Tap Sign-In**: Quick and secure authentication with Google
- ✅ **Account Selection Every Time**: Forces account picker on each login for flexibility
- ✅ **Auto-Populated Profiles**: Name, email, and phone automatically filled
- ✅ **Cross-Platform Support**: Works on Android, iOS, and Web
- ✅ **Fallback Registration**: Creates user profile if not exists

#### **Role-Based Access**
- **Producer/Dealer**: List products, manage inventory, handle orders
- **Industry/Customer**: Browse marketplace, request samples, place orders
- **Admin**: Moderate listings, manage users, oversee platform activity

### 🏠 Producer Dashboard

#### **Product Management**
- 📦 **Add Products with Images**
  - Product name, category, description
  - Available quantity and unit pricing
  - Minimum order quantity
  - Delivery options (Pickup, Delivery, Both)
  - Image upload via gallery picker
- 📝 **Edit & Delete Listings**
- 📊 **Real-time Inventory Tracking**

#### **Order Management**
- 📥 **View Incoming Orders**
- ✅ **Accept/Reject Orders**
- 🚚 **Mark as Delivered**
- 📜 **Order History**

#### **Sample Requests**
- 🔬 **Receive Sample Requests** from Industries
- ✔️ **Approve/Deny Requests**
- 📦 **Track Sample Delivery Status**

#### **Communication**
- 💬 **Integrated Messaging System**
  - Real-time chat with customers
  - Text input field for typing messages
  - Message timestamps
  - Sent/received message differentiation

### 🏭 Customer (Industry) Marketplace

#### **Product Discovery**
- 🔍 **Search & Filter Products**
  - Search by product name
  - Filter by category
  - Price range filtering
- 📸 **Rich Product Cards**
  - High-quality product images
  - Category badges
  - Price display
  - Professional card layouts

#### **Product Details & Producer Information** ⭐ NEW
- 📊 **Comprehensive Product Specifications**
  - Product name and description
  - Category classification
  - Available quantity
  - Unit pricing
  - Minimum order quantity
  - Delivery methods
- 👤 **Producer Contact Information**
  - Producer name
  - Company name
  - Phone number
  - Email address
  - One-tap "Contact Producer" button

#### **Ordering System**
- 🛒 **Request Samples**
  - One-click sample requests
  - Track request status
  - Receive notifications
- 📦 **Place Orders**
  - Specify quantity
  - Enter delivery address
  - Choose delivery method
  - Order confirmation
- 📱 **Order Tracking**
  - View order status
  - Track delivery progress
  - Order history

#### **Direct Communication** ⭐
- 💬 **Contact Producers Directly**
  - In-app messaging system
  - Text input for typing messages
  - Real-time message delivery
  - Conversation history

### 💬 Messaging System

#### **Features**
- 📨 **Real-Time Chat**
  - Instant message delivery
  - Message timestamps
  - Read receipts
- 🎨 **Message Styling**
  - Different colors for sent/received messages
  - Green background for your messages
  - Gray background for received messages
- 📝 **Text Input**
  - Easy-to-use text field at bottom
  - Send button (paper airplane icon)
  - Auto-scroll to latest message
- 🔗 **Product-Linked Conversations**
  - Chat tied to specific products
  - Context-aware discussions

### 👤 Profile Management

#### **User Profiles**
- ✏️ **Edit Personal Information**
  - Name
  - Email
  - Phone number
  - Company name
- 📸 **Profile Photo Upload**
- 🔄 **Update Credentials**
- 🚪 **Secure Logout**

### 🔧 Admin Dashboard

#### **User Management**
- 👥 **View All Users**
- 🚫 **Suspend/Activate Accounts**
- 🔍 **Search Users**
- 📊 **User Statistics**

#### **Product Moderation**
- 📦 **View All Listings**
- ❌ **Remove Inappropriate Content**
- ✅ **Verify Product Quality**
- 📈 **Marketplace Analytics**

#### **Platform Oversight**
- 📊 **Transaction Monitoring**
- 📉 **Activity Reports**
- ⚠️ **Issue Resolution**

---

## 🛠️ Tech Stack

### Frontend
- **Flutter** (v3.9+) - Cross-platform UI framework
- **Dart** - Programming language
- **Material Design 3** - Modern UI components
- **Custom Themes** - Consistent branding

### Backend & Services
- **Firebase Core** - App initialization
- **Firebase Authentication** - User authentication
  - Email/Password
  - Google Sign-In (OAuth 2.0)
- **Cloud Firestore** - NoSQL database
  - Real-time updates
  - Offline persistence
- **Firebase Storage** - Image hosting
- **Shared Preferences** - Local data storage

### Key Dependencies
```yaml
dependencies:
  flutter:
    sdk: flutter
  firebase_core: ^2.24.2
  firebase_auth: ^4.16.0
  cloud_firestore: ^4.14.0
  firebase_storage: ^11.6.0
  shared_preferences: ^2.2.2
  image_picker: ^1.0.5
  google_sign_in: ^6.2.1  # Google authentication
  cupertino_icons: ^1.0.2
```

---

## 🏗️ Architecture

### Data Models

#### User Model
```dart
{
  'uid': String,              // Unique user ID
  'name': String,             // Full name
  'email': String,            // Email address
  'phone': String,            // Phone number
  'role': String,             // 'producer', 'customer', 'admin'
  'company': String,          // Company name
  'createdAT': Timestamp      // Account creation date
}
```

#### Product Model
```dart
{
  'ownerId': String,          // Producer's UID
  'productName': String,
  'category': String,
  'description': String,
  'availableQuantity': int,
  'unitPrice': double,
  'minOrderQuantity': int,
  'imageUrl': String,         // Firebase Storage URL
  'deliveryMethods': List<String>,
  'status': String,           // 'active', 'inactive'
  'createdAT': Timestamp
}
```

#### Order Model
```dart
{
  'orderId': String,
  'productId': String,
  'producerId': String,
  'customerId': String,
  'quantity': int,
  'totalPrice': double,
  'deliveryAddress': String,
  'deliveryMethod': String,
  'status': String,           // 'pending', 'accepted', 'delivered'
  'orderDate': Timestamp
}
```

#### Sample Request Model
```dart
{
  'requestId': String,
  'productId': String,
  'producerId': String,
  'customerId': String,
  'status': String,           // 'pending', 'approved', 'denied'
  'requestDate': Timestamp
}
```

#### Message Model
```dart
{
  'conversationId': String,   // Unique conversation identifier
  'senderId': String,
  'receiverId': String,
  'text': String,             // Message content
  'timestamp': Timestamp,
  'read': bool                // Read receipt
}
```

### Application Flow

```
Splash Screen
    ↓
Onboarding (first-time users)
    ↓
Role Selection (Producer/Customer)
    ↓
Authentication (Email/Google)
    ↓
Dashboard (Role-specific)
    ↓
Core Features
```

---

## 🚀 Getting Started

### Prerequisites

Before you begin, ensure you have the following installed:

1. **Flutter SDK** (v3.9 or higher)
   - Download from: https://flutter.dev/docs/get-started/install
   - Follow installation guide for your OS

2. **Development Environment**
   - **Option A**: Android Studio (Recommended)
   - **Option B**: VS Code with Flutter extensions
   - **Option C**: IntelliJ IDEA with Flutter plugin

3. **Platform Requirements**
   - **Android**: Android Studio with Android SDK
   - **iOS**: Xcode (macOS only)
   - **Web**: Chrome browser

4. **Firebase Project**
   - Google account
   - Firebase console access

### Installation

#### Step 1: Clone the Repository

```bash
git clone https://github.com/yourusername/ecoconnect.git
cd ecoconnect
```

#### Step 2: Install Dependencies

```bash
flutter pub get
```

#### Step 3: Verify Installation

```bash
flutter doctor
```

Ensure all checks pass before proceeding.

#### Step 4: Run the Application

**For Android Emulator:**
```bash
flutter run
```

**For Specific Device:**
```bash
flutter devices  # List connected devices
flutter run -d <device_id>
```

**For Web:**
```bash
flutter run -d chrome
```

### Firebase Configuration

#### Step 1: Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click **"Add project"**
3. Enter project name: `EcoConnect`
4. Disable Google Analytics (optional)
5. Click **"Create project"**

#### Step 2: Add Android App

1. In Firebase Console, click **"Add app"** → Android
2. **Android package name**: `com.example.setu`
3. Register the app
4. **Download** `google-services.json`
5. Place file in: `android/app/google-services.json`

#### Step 3: Add iOS App (Optional)

1. Click **"Add app"** → iOS
2. **iOS bundle ID**: `com.example.ecoconnect`
3. Register the app
4. **Download** `GoogleService-Info.plist`
5. Place in: `ios/Runner/GoogleService-Info.plist`

#### Step 4: Add Web App (Optional)

1. Click **"Add app"** → Web
2. Register the app
3. Copy Firebase configuration
4. Update `web/index.html` with config

#### Step 5: Enable Firebase Services

**Enable Authentication:**
1. Go to **Authentication** → **Sign-in method**
2. Enable **Email/Password**
3. Enable **Google** sign-in
4. Click **Save**

**Enable Firestore Database:**
1. Go to **Firestore Database**
2. Click **"Create database"**
3. Start in **test mode** (we'll add security rules later)
4. Choose location (closest to your users)

**Enable Storage:**
1. Go to **Storage**
2. Click **"Get started"**
3. Start in **test mode**
4. Choose location

#### Step 6: Configure Firestore Security Rules

Replace default rules with:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection
    match /users/{userId} {
      allow read: if request.auth != null;
      allow write: if request.auth.uid == userId;
    }
    
    // Producer products
    match /producer/{productId} {
      allow read: if request.auth != null;
      allow create: if request.auth.uid == resource.data.ownerId;
      allow update, delete: if request.auth.uid == resource.data.ownerId;
    }
    
    // Orders
    match /orders/{orderId} {
      allow read: if request.auth.uid == resource.data.producerId 
                     || request.auth.uid == resource.data.customerId;
      allow create: if request.auth.uid == resource.data.customerId;
      allow update: if request.auth.uid == resource.data.producerId;
    }
    
    // Messages
    match /chatMessages/{messageId} {
      allow read: if request.auth.uid == resource.data.senderId 
                     || request.auth.uid == resource.data.receiverId;
      allow create: if request.auth.uid == request.resource.data.senderId;
    }
  }
}
```

### Google Sign-In Setup

#### Step 1: Configure OAuth Consent Screen

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Select your Firebase project
3. Navigate to **APIs & Services** → **OAuth consent screen**
4. Choose **External** user type
5. Fill in required fields:
   - App name: `EcoConnect`
   - User support email: Your email
   - Developer contact: Your email
6. Click **Save and Continue**

#### Step 2: Get SHA-1 Fingerprint (Android)

**Method 1: Using Command Line (Recommended)**

```powershell
# Navigate to your project
cd C:\Users\HP\Desktop\setu

# Build the app first (creates debug keystore)
flutter build apk

# Get SHA-1 fingerprint
keytool -list -v -keystore "$env:USERPROFILE\.android\debug.keystore" -alias androiddebugkey -storepass android -keypass android
```

**Method 2: Using Android Studio**

1. Open Android Studio
2. Click **Gradle** tab (right panel)
3. Navigate to: `:app` → `Tasks` → `android` → `signingReport`
4. Double-click `signingReport`
5. Find **SHA1** in output for `variant: debug`

**Method 3: Using PowerShell Script**

Create `get_sha1.ps1`:
```powershell
$androidPath = "$env:USERPROFILE\.android\debug.keystore"
keytool -list -v -keystore $androidPath -alias androiddebugkey -storepass android -keypass android
```

Run:
```powershell
.\get_sha1.ps1
```

#### Step 3: Add SHA-1 to Firebase

1. Go to **Firebase Console** → **Project Settings**
2. Scroll to **"Your apps"** section
3. Click your Android app
4. Under **"SHA certificate fingerprints"**, click **"Add fingerprint"**
5. Paste the SHA-1 value (format: `AA:BB:CC:DD:...`)
6. Click **Save**

#### Step 4: Download Updated Configuration

1. After adding SHA-1, download updated `google-services.json`
2. Replace existing file in `android/app/`
3. Rebuild your app:
   ```bash
   flutter clean
   flutter pub get
   flutter build apk
   ```

#### Step 5: Test Google Sign-In

1. Run the app on a physical device or emulator with Google Play Services
2. Tap **"Sign in with Google"**
3. Account selector should appear (every time!)
4. Select an account
5. Should authenticate successfully

---

## 📱 Usage

### For Producers/Dealers

#### First-Time Setup
1. **Register Account**
   - Enter email and password (or use Google Sign-In)
   - Select role: **"Producer / Dealer"**
   - Complete profile information

2. **Add Your First Product**
   - Tap **"Add Product"** on dashboard
   - Fill in product details:
     - Product name (e.g., "Rice Husk")
     - Category (e.g., "Agricultural Waste")
     - Description
     - Available quantity
     - Unit price
     - Minimum order quantity
     - Delivery options
   - Upload product image from gallery
   - Tap **"Submit"**

#### Daily Operations

**Manage Products:**
- View all your listings
- Edit product details
- Update quantities
- Delete inactive listings

**Handle Orders:**
- Receive order notifications
- Review order details
- Accept or reject orders
- Mark as delivered after completion

**Process Sample Requests:**
- View incoming sample requests
- Approve legitimate requests
- Arrange sample delivery
- Track request status

**Communicate with Customers:**
- Respond to messages
- Answer product inquiries
- Negotiate prices
- Arrange deliveries

### For Customers/Industries

#### Getting Started
1. **Create Account**
   - Register with email/password or Google Sign-In
   - Select role: **"Customer"**
   - Complete company profile

2. **Browse Marketplace**
   - Search for products by name
   - Filter by category
   - View product cards with images and prices

#### Placing Orders

**Request Samples:**
1. Select a product
2. Review producer information
3. Tap **"Request Sample"**
4. Wait for producer approval
5. Track delivery status

**Place Bulk Orders:**
1. Browse product catalog
2. View detailed specifications
3. Contact producer if needed
4. Tap **"Order Now"**
5. Enter quantity and delivery address
6. Confirm order

**Track Orders:**
- View all orders in "My Orders"
- Check order status
- Track delivery progress
- View order history

#### Communication

**Contact Producers:**
1. From product details page
2. Tap **"Contact Producer"**
3. Type message in text field
4. Send message
5. Receive real-time responses

### For Admins

#### Dashboard Overview
- View platform statistics
- Monitor user activity
- Track transactions
- Review analytics

#### User Management
- Browse all users
- Search by name/email
- Suspend problematic accounts
- Reactivate suspended users

#### Product Moderation
- Review all listings
- Remove inappropriate content
- Verify product quality
- Ensure compliance

---

## 📸 Screenshots

### Authentication Flow
- **Splash Screen**: Gradient background with EcoConnect logo
- **Onboarding**: Three-page carousel explaining features
- **Role Selection**: Professional cards for Producer/Customer
- **Login**: Email/password form with Google Sign-In option
- **Signup**: Comprehensive registration form

### Producer Experience
- **Dashboard**: Stat cards showing listings, orders, samples
- **Add Product**: Form with image upload
- **My Products**: List of active listings
- **Orders**: Order management interface

### Customer Experience
- **Marketplace**: Product cards with search functionality
- **Product Details**: Rich product showcase with producer info
- **Producer Contact**: Contact information card with action buttons
- **Orders**: Order tracking interface

### Messaging
- **Conversations**: List of active chats
- **Chat Interface**: Message bubbles with text input

---

## 📂 Project Structure

```
lib/
├── main.dart                 # Main application entry point
│   ├── MyApp                 # Root widget with theme configuration
│   ├── SplashScreen          # Initial loading screen
│   ├── OnboardingScreen      # First-time user introduction
│   ├── RoleSelectionScreen   # Producer/Customer selection
│   ├── LoginScreen           # Email/Google authentication
│   ├── SignupScreen          # User registration
│   ├── ForgotPasswordScreen  # Password recovery
│   ├── ProducerDashboard     # Producer home screen
│   ├── CustomerHomeScreen    # Customer marketplace
│   ├── AdminDashboard        # Admin control panel
│   ├── AddProductScreen      # Product creation form
│   ├── MyProductsScreen      # Producer's product list
│   ├── ProducerOrdersScreen  # Order management
│   ├── CustomerOrdersScreen  # Customer's orders
│   ├── ProductDetailScreen   # Product showcase with producer info
│   ├── PlaceOrderScreen      # Order placement
│   ├── MessagesScreen        # Conversation list
│   ├── ChatDetailScreen      # Real-time chat interface
│   ├── ProfileScreen         # User profile management
│   └── SettingsScreen        # App settings
│
android/
├── app/
│   ├── src/
│   │   ├── main/
│   │   │   ├── AndroidManifest.xml
│   │   │   ├── java/          # Native Android code
│   │   │   ├── kotlin/        # Kotlin source files
│   │   │   └── res/           # Android resources
│   │   └── google-services.json  # Firebase configuration
│   └── build.gradle.kts       # Android build configuration
│
ios/
├── Runner/
│   ├── GoogleService-Info.plist  # Firebase iOS config
│   └── AppDelegate.swift         # iOS app delegate
│
web/
├── index.html               # Web app entry point
└── manifest.json            # Web app manifest
```

---

## 🔒 Security Features

### Authentication Security
- ✅ **Email Validation**: Smart typo detection prevents misdirected emails
- ✅ **Password Requirements**: Minimum 6 characters enforced
- ✅ **Firebase Auth**: Industry-standard authentication service
- ✅ **Google OAuth 2.0**: Secure token-based authentication
- ✅ **Session Management**: Automatic token refresh

### Data Protection
- ✅ **Firestore Security Rules**: Role-based access control
- ✅ **Storage Rules**: Only owners can modify their files
- ✅ **Input Validation**: All user inputs sanitized
- ✅ **XSS Prevention**: Firebase handles escaping

### Privacy Features
- ✅ **Role Isolation**: Users can only access role-appropriate data
- ✅ **Message Privacy**: Only conversation participants can read messages
- ✅ **Data Minimization**: Only essential data collected
- ✅ **No Third-Party Analytics**: User data stays private

---

## 🤝 Contributing

We welcome contributions! Here's how you can help:

### Reporting Bugs
1. Check existing issues
2. Create a new issue with:
   - Clear description
   - Steps to reproduce
   - Expected behavior
   - Actual behavior
   - Screenshots (if applicable)

### Suggesting Features
1. Open an issue with **[FEATURE REQUEST]** label
2. Describe the feature in detail
3. Explain why it's needed
4. Provide use cases

### Submitting Pull Requests
1. Fork the repository
2. Create a feature branch:
   ```bash
   git checkout -b feature/amazing-feature
   ```
3. Make your changes
4. Test thoroughly
5. Commit with clear messages:
   ```bash
   git commit -m "Add amazing feature"
   ```
6. Push to your branch:
   ```bash
   git push origin feature/amazing-feature
   ```
7. Open a Pull Request

### Code Style Guidelines
- Follow Dart style guide
- Use meaningful variable names
- Add comments for complex logic
- Keep functions small and focused
- Write tests for new features

---

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

**MIT License Summary:**
- ✅ Free to use for personal and commercial projects
- ✅ Can modify and distribute
- ✅ Must include original license and copyright notice
- ❌ No warranty provided

---

## 🎯 Key Achievements

### Professional UI/UX
- ✨ **Gradient Backgrounds**: Consistent green-to-teal theme across all screens
- ✨ **Card-Based Layouts**: Modern, elevated cards for content organization
- ✨ **Professional Typography**: Clear hierarchy with proper font sizes
- ✨ **Color-Coded Elements**: Intuitive visual feedback
- ✨ **Smooth Animations**: Delightful transitions and interactions

### Enhanced User Experience
- ✨ **Smart Email Validation**: Prevents common typos
- ✨ **Google Sign-In**: One-tap authentication with account flexibility
- ✨ **Producer Transparency**: Complete contact information builds trust
- ✨ **Real-Time Messaging**: Instant communication between buyers and sellers
- ✨ **Intuitive Navigation**: Easy-to-use interface for all user types

### Technical Excellence
- ✨ **Clean Architecture**: Well-organized, maintainable code
- ✨ **Efficient State Management**: Smooth performance
- ✨ **Offline Support**: Works without constant internet connection
- ✨ **Image Optimization**: Efficient storage and loading
- ✨ **Scalable Design**: Ready for growth

---

<div align="center">

**Built with ❤️ for a Sustainable Future**

[![Flutter](https://img.shields.io/badge/Built%20with-Flutter-blue)](https://flutter.dev)
[![Firebase](https://img.shields.io/badge/Powered%20by-Firebase-orange)](https://firebase.google.com)

</div>
