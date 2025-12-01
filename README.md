# pokemon_wiki

Pokédex – Responsive Flutter Application
 Overview

This project is a responsive Pokédex application built with Flutter.
It allows users to explore Pokémon data, search by name, mark favorites, write notes, and view basic statistics.

The app is designed to work seamlessly across mobile, tablet, and desktop screen sizes.

🌐 Deployed Application

You can use the app online here:

https://kducieos.github.io/agnostic-1/


Features
Responsive Layout

Mobile: 2-column layout

Tablet: 3-column layout

Desktop: 5-column layout

Automatically adapts through ResponsiveLayout widget


Persistent Data

The app stores user data using SharedPreferences:

Favorite Pokémon

Notes added to each Pokémon

These values remain after app restart, satisfying the persistence requirement.


Interactive Data

Search Pokémon by name

Open detail pages

Mark and unmark favorites

Add notes

View statistics visualizing Pokémon type distribution


Navigation

The app contains four main pages:

Page	Description
Home Page	Pokémon list + search bar
Detail Page	Pokémon info, note input, favorite toggle
Favorites Page	List of favorited Pokémon
Stats Page	Pokémon type count visualization

Dynamic route with path variable:

/pokemon/:id

How to Run Locally
1. Install Dependencies
flutter pub get

2. Run App (Web / Windows / Chrome)
flutter run -d chrome

Project Structure
lib/
  models/
    pokemon.dart
  services/
    api.dart
  pages/
    home_page.dart
    pokemon_detail_page.dart
    favorites_page.dart
    stats_page.dart
  widgets/
    pokemon_card.dart
    responsive_layout.dart
main.dart

Technologies Used

Flutter

Dart

Material Design

SharedPreferences

PokeAPI (REST API)
