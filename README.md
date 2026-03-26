# 🍲 Global Recipe Explorer
**A data-driven mobile application for discovering and categorizing international culinary recipes.**

[![Platform](https://img.shields.io/badge/platform-Android-blue)](#)
[![Tech Stack](https://img.shields.io/badge/stack-Flutter%20%2F%20Dart-brightgreen)](#)

---

## 📱 Project Overview
This application serves as a comprehensive recipe dictionary. It was built to demonstrate proficiency in handling complex data structures, API integrations, and multi-layered navigation. The core focus of the application is providing users with highly flexible search capabilities, allowing them to query a massive database of recipes through multiple relational lenses (by origin, category, specific ingredients, or even alphabetical sorting).

As a developer, I designed the UI and the underlying logic to be highly modular, ensuring that the presentation of list data remains consistent, performant, and scalable regardless of which search parameter the user applies.

---

## ✨ Core Features

### 1. Multi-Parameter Search Engine
The application moves beyond basic text search by offering five distinct querying methods to filter the database:
* **Search By Name:** Direct querying for specific dishes (e.g., "Beef Rendang").
* **Search By Ingredient:** Filters recipes that utilize a specific core component.
* **Search By Category:** Filters dishes based on their type (e.g., Desserts, Seafood, Sides).
* **Search By Country:** Queries recipes based on their geographic origin.
* **Search By First Letter:** An alphabetical index search for browsing.

### 2. Deep-Dive Encyclopedic Views
* **Category Hub:** Provides detailed historical and culinary background information for each category before diving into the recipes.
* **Ingredient Hub:** Provides rich, encyclopedic text about base ingredients and links directly to all associated recipes.

### 3. Dynamic Recipe Details
Clicking on any recipe card across the app routes to a unified Detail View that systematically breaks down the food origin, a precise list of ingredients with exact measurements, and step-by-step instructions.

### 4. Daily Discovery
The Home Screen acts as a discovery engine, automatically fetching and displaying a randomized recipe recommendation every time the user opens the app.

---

## 🛠️ Technical Implementation & Architecture

### **Clean Architecture**
The codebase is structured using Clean Architecture principles, ensuring a strict separation of concerns between the Presentation, Domain, and Data layers. This modular approach keeps the business logic independent of the UI, making the application highly testable, scalable, and easier to maintain.

### **Robust State Management**
To guarantee a seamless and responsive user experience, the app implements modern state management [Note: You can insert Riverpod, BLoC, or Provider here]. This architecture ensures the UI reacts instantly to data changes, eliminates unnecessary widget rebuilds, and elegantly handles loading, success, and error states during network requests.

### **Declarative Navigation with Go Router**
Navigating a complex, multi-layered database requires predictable user flows. By implementing **Go Router**, the application utilizes declarative routing. This allows for clean, context-free navigation, deep linking capabilities, and smooth transitions—especially crucial when users pivot deeply from an 'Ingredient' summary directly into a nested 'Recipe Detail' screen.

### **Reusable UI Components**
To maintain a DRY (Don't Repeat Yourself) codebase, the recipe list items are built as custom, reusable widgets. They accept dynamic data models, meaning the exact same UI component is rendered whether the data is fetched from an "Ingredient Search" or a "Country Search."

---

## 📸 Application Flow

| Daily Discovery | Flexible Search | Encyclopedic Categories |
| :---: | :---: | :---: |
| *(Add Home screen image)* | *(Add Search Menu image)* | *(Add Category info image)* |

---

## 🚀 How to Run Locally
1. **Clone the repository:**
   ```bash
   git clone [https://github.com/ivanpahlevi8/RecipeApp.git](https://github.com/ivanpahlevi8/RecipeApp.git)
