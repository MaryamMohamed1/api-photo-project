import 'dart:io';
import 'package:flutter/material.dart';
import 'api_service.dart';
import 'photo_model.dart';

void main() {
  HttpOverrides.global = MyHttpOverrides(); 
  runApp(const MyPhotoApp());
}class MyPhotoApp extends StatelessWidget {
  const MyPhotoApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.deepPurple),
      home: const PhotosScreen(),
    );
  }
}
class PhotosScreen extends StatelessWidget {
  const PhotosScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final ApiService apiService = ApiService();
    return Scaffold(
      appBar: AppBar(
        title: const Text("gallery photo"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: FutureBuilder<List<Photo>>(
        future: apiService.fetchPhotos(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("mistake: ${snapshot.error}"));
          } else {
            final photos = snapshot.data!;
            return ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: photos.length,
              itemBuilder: (context, index) {
                return Card(
                  clipBehavior: Clip.antiAlias,
                  margin: const EdgeInsets.only(bottom: 15),
                  child: Column(
                    children: [
                      Image.network(
                      'https://picsum.photos/400/200?random=${photos[index].id}',                        
                      height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return const SizedBox(
                            height: 200,
                            child: Center(child: CircularProgressIndicator()),
                          );
                        },
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          photos[index].title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}