# Socialcademy

A social media iOS application built with **SwiftUI**, featuring user authentication, posts, profiles, and a clean layered architecture.

Socialcademy explores how a real-world SwiftUI application can separate UI, business logic, data access, and authentication concerns into maintainable components.

## Overview

Socialcademy provides the foundations of a native social networking experience.

Users can authenticate, browse posts, create new content, and access their profile through a tab-based SwiftUI interface.

Beyond the UI itself, the project focuses on application architecture by separating responsibilities between **Views, ViewModels, Services, Repositories, and Models**.

## Features

* User authentication flow
* Social post feed
* Create new posts
* User profile interface
* Tab-based navigation
* Dedicated authentication service
* Repository abstraction for post data
* ViewModels for UI state and business logic
* Reusable supporting SwiftUI components

## Architecture

The application uses a layered, MVVM-oriented structure:

```text
socialcademy/
├── Models/
│   └── Post.swift
├── Repositories/
│   └── PostsRepository.swift
├── Services/
│   └── AuthService.swift
├── SupportingViews/
├── Utilities/
├── ViewModels/
│   ├── AuthViewModel.swift
│   ├── FormViewModel.swift
│   ├── PostRowViewModel.swift
│   └── PostsViewModel.swift
├── Views/
│   ├── AuthView.swift
│   ├── MainTabView.swift
│   ├── NewPostForm.swift
│   ├── PostRow.swift
│   ├── PostsList.swift
│   └── ProfileView.swift
└── socialcademyApp.swift
```

### Views

SwiftUI views define the application's presentation layer, including authentication, the main feed, post creation, and the user profile.

### ViewModels

ViewModels manage presentation state and isolate application logic from the SwiftUI views.

### Services

`AuthService` encapsulates authentication-related responsibilities.

### Repositories

`PostsRepository` provides a dedicated data-access layer for social posts, keeping persistence and data operations separate from the UI.

## Tech Stack

* **Swift**
* **SwiftUI**
* **MVVM**
* **Repository Pattern**
* **Service Layer**
* **Xcode**

## Getting Started

Clone the repository:

```bash
git clone https://github.com/morealcode/Socialcademy.git
```

Open the Xcode project:

```text
socialcademy/socialcademy.xcodeproj
```

Then select an iOS Simulator or connected device and run the application with `⌘R`.

## What I Practiced

Socialcademy was built to explore several concepts involved in creating larger iOS applications:

* SwiftUI application architecture
* MVVM
* Authentication flows
* Repository pattern
* Separation of data access and presentation logic
* Form state management
* Reusable SwiftUI components
* Tab-based application navigation
* Organizing a growing Swift codebase
