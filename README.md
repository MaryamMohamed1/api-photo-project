# 📸 Photos API Explorer

A clean and responsive Flutter application demonstrating how to fetch and display image data from a RESTful API. 

## 🚀 About The Project

This project was built to practice API integration in Flutter. It connects to the [JSONPlaceholder](https://jsonplaceholder.typicode.com/) fake API, retrieves a list of photos, and displays them in a beautifully designed, scrollable card layout. 

The application successfully handles network requests, parses JSON data into Dart models, and manages asynchronous UI states (Loading, Error, and Success).

## ✨ Features

* **Real-time API Fetching:** Uses the `http` package to get data from an external server.
* **JSON Parsing:** Converts raw JSON data into strongly-typed Dart objects (`Photo` model).
* **Network Images:** Efficiently loads and displays images directly from URLs using `Image.network`.
* **State Management:** Uses `FutureBuilder` to smoothly handle loading indicators and error messages.
* **Clean UI:** Implements a visually appealing `ListView` with `Card` widgets and rounded corners.

## 🛠️ Built With

* **[Flutter](https://flutter.dev/)** - UI Toolkit
* **[Dart](https://dart.dev/)** - Programming Language
* **[http (^1.1.0)](https://pub.dev/packages/http)** - Network Requests Package


