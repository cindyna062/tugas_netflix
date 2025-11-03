import 'package:flutter/material.dart';
import 'widgets/content_header.dart';
import 'widgets/content_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Data dummy untuk baris film
  final List<String> movieTitles = const [
    'My List', 
    'Trending Now', 
    'New Releases', 
    'Only on Netflix',
    'Action & Adventure'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          // 🎬 1. App Bar Kustom (Logo dan Ikon)
          const SliverAppBar(
            backgroundColor: Colors.black,
            floating: true, // App Bar akan muncul/sembunyi saat scrolling
            centerTitle: false,
            // Logo 'N' Merah
            leading: Padding(
              padding: EdgeInsets.only(left: 10.0),
              child: Text(
                'N',
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -2,
                ),
              ),
            ),
            actions: [
              IconButton(icon: Icon(Icons.cast, color: Colors.white), onPressed: null),
              SizedBox(width: 8),
              IconButton(icon: Icon(Icons.person, color: Colors.white), onPressed: null),
            ],
          ),

          // 🖼️ 2. Header Utama (Main Banner Film)
          const SliverToBoxAdapter(
            child: ContentHeader(),
          ),

          // 📽️ 3. Baris Daftar Film (Content Rows)
          ...movieTitles.map((title) => SliverToBoxAdapter(
                child: ContentList(
                  key: ValueKey(title), // Kunci unik untuk setiap baris
                  title: title, 
                  isOriginals: title == 'Only on Netflix', // Contoh untuk styling berbeda
                ),
              )).toList(),
              
          // Ruang di bagian bawah
          const SliverToBoxAdapter(child: SizedBox(height: 50)),
        ],
      ),
    );
  }
}