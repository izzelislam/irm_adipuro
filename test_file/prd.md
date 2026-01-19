📑 Product Requirement Document (PRD)
=====================================

**Product Name:** IRM Information App**Platform:** Flutter (Android & iOS)**Backend & Database:** Firebase (Authentication, Firestore, Storage, Cloud Messaging)**Target Users:** IRM community members & general public

1\. 🎯 Product Goals
--------------------

The application will serve as a digital hub for the IRM community, providing:

*   Access to **Taklim (study sessions) schedules**.
    
*   **Prayer times** based on user location.
    
*   **Information banners & announcements**.
    
*   **Kitab & Ngaji modules** (future features with _Coming Soon_ placeholder).
    
*   **Push notifications** for reminders and announcements.
    
*   A **role-based system** for admins to manage content easily.
    

2\. 📱 Core Features
--------------------

### 2.1. **Authentication**

*   Firebase Authentication (email/password).
    
*   Role-based access control:
    
    *   **Admin** → Create, edit, delete schedules, info, and banners.
        
    *   **User** → Read-only access.
        
*   Password reset via email.
    

### 2.2. **Taklim Schedule**

*   List of upcoming Taklim events (date, location, speaker).
    
*   Detail page with extended description and optional map location.
    
*   Admin CRUD functionality.
    
*   Sorted by nearest date.
    

### 2.3. **Prayer Schedule**

*   Auto-detect user location via GPS.
    
*   Display daily prayer times: **Subuh, Dzuhur, Ashar, Maghrib, Isya**.
    
*   Optional prayer reminder notifications.
    
*   Admin can override or manually adjust times if needed.
    

### 2.4. **Info & Banner**

*   Page for announcements and community news.
    
*   Banners include **image + title + creation date**.
    
*   Admin CRUD functionality.
    

### 2.5. **Kitab & Ngaji**

*   Placeholder feature for **future development**.
    
*   When accessed, show **“Coming Soon” popup dialog**.
    
*   Will later include details about study materials and donation/infaq.
    

### 2.6. **Push Notifications**

*   Implemented via **Firebase Cloud Messaging (FCM)**.
    
*   Types of notifications:
    
    *   New Taklim schedule.
        
    *   New announcement/banner.
        
    *   Prayer reminders.
        
*   Users can enable/disable notifications in settings.
    

3\. 🏗️ Technical Architecture
------------------------------

### 3.1. **Frontend (Flutter)**

*   **Framework:** Flutter 3.x.
    
*   **State Management:** **BLoC (Business Logic Component)**.
    
*   **Navigation:** Navigator 2.0 (using go\_router).
    
*   **UI:** Material Design system with responsive layout.
    
*   **Platforms Supported:** Android & iOS.
    

### 3.2. **Backend (Firebase)**

*   **Firebase Authentication** → User login/register.
    
*   **Cloud Firestore** → Store schedules, user roles, info, banners.
    
*   **Firebase Storage** → Store uploaded images (banners, info).
    
*   **Firebase Cloud Messaging (FCM)** → Push notifications.
    

4\. 📂 Firestore Data Structure
-------------------------------

### 4.1. **Users**

Plain textANTLR4BashCC#CSSCoffeeScriptCMakeDartDjangoDockerEJSErlangGitGoGraphQLGroovyHTMLJavaJavaScriptJSONJSXKotlinLaTeXLessLuaMakefileMarkdownMATLABMarkupObjective-CPerlPHPPowerShell.propertiesProtocol BuffersPythonRRubySass (Sass)Sass (Scss)SchemeSQLShellSwiftSVGTSXTypeScriptWebAssemblyYAMLXML`   {    "uid": "abc123",    "name": "John Doe",    "email": "user@example.com",    "role": "admin", // "admin" or "user"    "created_at": "2025-10-01"  }   `

### 4.2. **Taklim Schedules**

Plain textANTLR4BashCC#CSSCoffeeScriptCMakeDartDjangoDockerEJSErlangGitGoGraphQLGroovyHTMLJavaJavaScriptJSONJSXKotlinLaTeXLessLuaMakefileMarkdownMATLABMarkupObjective-CPerlPHPPowerShell.propertiesProtocol BuffersPythonRRubySass (Sass)Sass (Scss)SchemeSQLShellSwiftSVGTSXTypeScriptWebAssemblyYAMLXML`   {    "id": "taklim001",    "date": "2026-08-12",    "location": "Mulyono’s House",    "speaker": "SDR Mulyani",    "description": "Sunday morning study session",    "created_at": "2025-10-01"  }   `

### 4.3. **Prayer Schedules**

Plain textANTLR4BashCC#CSSCoffeeScriptCMakeDartDjangoDockerEJSErlangGitGoGraphQLGroovyHTMLJavaJavaScriptJSONJSXKotlinLaTeXLessLuaMakefileMarkdownMATLABMarkupObjective-CPerlPHPPowerShell.propertiesProtocol BuffersPythonRRubySass (Sass)Sass (Scss)SchemeSQLShellSwiftSVGTSXTypeScriptWebAssemblyYAMLXML`   {    "id": "pray001",    "location": "Magelang",    "date": "2026-06-24",    "times": {      "subuh": "04:00",      "dzuhur": "12:00",      "ashar": "15:00",      "maghrib": "18:00",      "isya": "19:00"    }  }   `

### 4.4. **Banners**

Plain textANTLR4BashCC#CSSCoffeeScriptCMakeDartDjangoDockerEJSErlangGitGoGraphQLGroovyHTMLJavaJavaScriptJSONJSXKotlinLaTeXLessLuaMakefileMarkdownMATLABMarkupObjective-CPerlPHPPowerShell.propertiesProtocol BuffersPythonRRubySass (Sass)Sass (Scss)SchemeSQLShellSwiftSVGTSXTypeScriptWebAssemblyYAMLXML`   {    "id": "banner001",    "title": "Special Muharram Event",    "image_url": "https://firebase.com/banner.jpg",    "created_at": "2026-08-12"  }   `

### 4.5. **Info/Announcements**

Plain textANTLR4BashCC#CSSCoffeeScriptCMakeDartDjangoDockerEJSErlangGitGoGraphQLGroovyHTMLJavaJavaScriptJSONJSXKotlinLaTeXLessLuaMakefileMarkdownMATLABMarkupObjective-CPerlPHPPowerShell.propertiesProtocol BuffersPythonRRubySass (Sass)Sass (Scss)SchemeSQLShellSwiftSVGTSXTypeScriptWebAssemblyYAMLXML`   {    "id": "info001",    "title": "New Infaq Program",    "description": "Donate for kitab distribution",    "image_url": "https://firebase.com/info.jpg",    "date": "2026-08-15",    "created_at": "2025-10-01"  }   `

5\. 🎨 UI/UX Design
-------------------

### 5.1. **Main Navigation (Bottom Nav Bar)**

1.  **Home** → Highlight nearest Taklim & today’s prayer times.
    
2.  **Taklim** → List & detail page.
    
3.  **Prayer** → Daily prayer schedule.
    
4.  **Info/Banner** → Announcements & banners.
    
5.  **Profile** → User profile, settings & logout.
    

### 5.2. **Home Screen**

*   Location & date header.
    
*   Today’s **Prayer Times widget**.
    
*   Upcoming **Taklim highlight card**.
    
*   Rotating **banner carousel**.
    

### 5.3. **Admin Panel**

*   Manage Taklim schedules.
    
*   Manage Prayer schedules.
    
*   Manage Banners.
    
*   Manage Info/Announcements.
    

### 5.4. **Kitab & Ngaji**

*   “This feature is coming soon. Stay tuned!”
    

6\. 🔒 Security
---------------

*   **Firestore Security Rules:**
    
    *   Only admin can **write** (create, update, delete).
        
    *   user can only **read**.
        
*   Input validation (date, time, image size limit ≤ 2MB).
    
*   Authentication required for all operations.
    

7\. 🚀 Development Roadmap
--------------------------

### 7.1. **Version 1.0**

*   Authentication (login/register).
    
*   Taklim Schedule (list + detail).
    
*   Prayer Times (auto-location).
    
*   Info & Banner.
    
*   Kitab/Ngaji (Coming Soon popup).
    

### 7.2. **Version 1.1**

*   Push Notifications (Taklim, Info).
    
*   Prayer Reminder notifications.
    

### 7.3. **Version 1.2**

*   Kitab & Ngaji full implementation.
    
*   Multi-language support (English, Bahasa Indonesia).
    

8\. 📂 Flutter Project Folder Structure
---------------------------------------

Plain textANTLR4BashCC#CSSCoffeeScriptCMakeDartDjangoDockerEJSErlangGitGoGraphQLGroovyHTMLJavaJavaScriptJSONJSXKotlinLaTeXLessLuaMakefileMarkdownMATLABMarkupObjective-CPerlPHPPowerShell.propertiesProtocol BuffersPythonRRubySass (Sass)Sass (Scss)SchemeSQLShellSwiftSVGTSXTypeScriptWebAssemblyYAMLXML`   lib/  │── main.dart  │── core/          # configs, constants, themes  │── data/          # models, repositories  │── services/      # firebase services  │── features/  │   ├── auth/      # login, register (BLoC)  │   ├── home/      # dashboard (BLoC)  │   ├── taklim/    # schedules (BLoC)  │   ├── prayer/    # prayer times (BLoC)  │   ├── banner/    # info & banners (BLoC)  │   ├── kitab/     # coming soon popup  │   └── profile/   # user profile, settings  │── widgets/       # shared/reusable widgets   `