# 🍳 Recipe Discovery App
**A high-performance mobile application for culinary management and discovery.**

[![Platform](https://img.shields.io/badge/platform-Android%20%7C%20iOS-blue)](#)
[![Framework](https://img.shields.io/badge/framework-Flutter%20%2F%20React%20Native-brightgreen)](#)
[![License](https://img.shields.io/badge/license-MIT-green)](#)

---

## 📱 Project Overview
Born out of a personal passion for making staples like bread and pancakes entirely from scratch using minimal ingredients, this application provides a seamless experience for users to discover, filter, and save recipes. Built with a focus on **offline-first capabilities** and **clean architecture**, it ensures a smooth user experience even on low-bandwidth connections.

### Why this project?
As a developer transitioning into remote mobile development, I approach application building with a strict "systems" mindset. This project allowed me to solve complex state management challenges and implement a robust data layer capable of handling relational data efficiently, mimicking the precision required in engineering.

---

## ✨ Key Features
* **Smart Ingredient Filtering:** Search for recipes based strictly on what is currently in your pantry—perfect for minimalist baking from scratch.
* **Offline Mode:** View saved recipes without an internet connection using local caching.
* **Dynamic Servings:** Automatically calculates and scales ingredient quantities when a user changes the serving size.
* **Dark Mode Support:** Full UI adaptation for system-level theme preferences.
* **Step-by-Step Instructions:** Interactive cooking guide to keep users engaged and on track.

---

## 🛠️ Tech Stack & Architecture
* **Frontend:** [Flutter / React Native]
* **State Management:** [e.g., BLoC / Provider / Redux] – Chosen for predictable state transitions and testability.
* **Local Database:** [e.g., Hive / SQLite] – Implemented for persistent storage and offline access.
* **Networking:** [e.g., Dio / Axios] – Configured with interceptors for global error handling and logging.
* **Design Pattern:** **MVVM (Model-View-ViewModel)** to decouple business logic from the UI.

---

## 🏗️ Technical Challenges & Engineering Solutions

### 1. Optimizing Image Rendering
**Challenge:** Loading high-resolution culinary images caused "jank" (stuttering) during fast scrolling in long lists.
**Solution:** I implemented a **Lazy Loading** strategy combined with **Memory Caching**. By using low-quality image placeholders (LQIP), I improved the perceived performance, allowing the UI to remain highly responsive while high-res assets loaded asynchronously.

### 2. Relational Data Management
**Challenge:** Handling the relationship between Users, Recipes, and "Favorite" status across multiple screens without data desync.
**Solution:** I designed a relational data layer. Instead of storing favorites as a simple, flat list, I used a Junction Table logic within the local state to ensure a single source of truth. Favoriting a recipe in one tab instantly updates the UI across the entire application without requiring redundant API calls.

---

## 📸 Screenshots
| Home Screen | Recipe Detail | Search & Filters |
| :---: | :---: | :---: |
| ![Home](link-to-your-image-1) | ![Detail](link-to-your-image-2) | ![Search](link-to-your-image-3) |

---

## 🚀 How to Run locally
1. **Clone the repository:** ```bash
   git clone [https://github.com/yourusername/recipe-app.git](https://github.com/yourusername/recipe-app.git)
