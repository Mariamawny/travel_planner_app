# ✈️ Travel Planner App

A Flutter-based travel planning application that helps users create personalized travel plans based on their destination, trip duration, budget, and interests.

The application integrates external APIs to retrieve real-world place information and geographic coordinates, while providing local storage for saving and managing generated trips.

---

## 📱 Project Overview

Travel Planner is a mobile application designed to simplify the process of planning trips.

Users can enter their travel preferences, including:

- 📍 Destination
- 💰 Budget
- 📅 Number of days
- ❤️ Travel interests

The application then retrieves relevant places and information using external APIs, organizes them into a day-by-day travel plan, and displays the locations on an interactive map.

Users can also save generated trips locally for later access.

---

## 🎯 Project Objectives

The main objectives of the application are to:

- Provide a simple and user-friendly travel planning experience.
- Generate personalized travel itineraries based on user preferences.
- Retrieve real-world place information through external APIs.
- Display travel destinations using an interactive map.
- Allow users to save, view, update, and delete their trips.
- Demonstrate API integration and local data persistence using Flutter.

---

## 🏗️ System Architecture

The application follows a lightweight client-side architecture:

```text
                ┌─────────────────────┐
                │      Flutter UI     │
                └──────────┬──────────┘
                           │
                           ▼
                ┌─────────────────────┐
                │   Travel Services   │
                └──────────┬──────────┘
                           │
             ┌─────────────┴─────────────┐
             ▼                           ▼
    ┌──────────────────┐       ┌──────────────────┐
    │  Wikipedia API   │       │ Nominatim API    │
    │ Place Information│       │ Geo Coordinates  │
    └──────────────────┘       └──────────────────┘
                           │
                           ▼
                ┌─────────────────────┐
                │    Trip Model       │
                └──────────┬──────────┘
                           │
             ┌─────────────┴─────────────┐
             ▼                           ▼
    ┌──────────────────┐       ┌──────────────────┐
    │ SharedPreferences│       │  OpenStreetMap   │
    │ Local Storage    │       │  Interactive Map │
    └──────────────────┘       └──────────────────┘
