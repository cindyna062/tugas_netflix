import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class ContentHeader extends StatelessWidget {
  const ContentHeader({super.key});

  // Dummy data untuk Carousel
  final List<String> dummyMovies = const [
    'Movie 1', 'Movie 2', 'Movie 3', 'Movie 4'
  ];

  @override
  Widget build(BuildContext context) {
    return CarouselSlider.builder(
      itemCount: dummyMovies.length,
      itemBuilder: (context, index, realIndex) {
        // Konten utama di dalam slider
        return Stack(
          alignment: Alignment.center,
          children: [
            // 🎬 Gambar Banner Utama (Placeholder)
            Container(
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Colors.grey.shade900,
                // Dalam aplikasi nyata, ini adalah tempat Anda menempatkan Image.network
                image: DecorationImage(
                  image: NetworkImage('https://picsum.photos/id/${100 + index}/800/500'),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.black.withOpacity(0.3), // Sedikit gelap agar teks terlihat
                    BlendMode.darken,
                  ),
                ),
              ),
              child: Center(
                child: Text(
                  dummyMovies[index],
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            
            // Gradient Hitam di bawah
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 150,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.black, Colors.transparent],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
              ),
            ),

            // Tombol Aksi
            Positioned(
              bottom: 20,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add, color: Colors.white),
                    label: const Text('My List', style: TextStyle(color: Colors.white)),
                  ),
                  TextButton.icon(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    ),
                    onPressed: () {},
                    icon: const Icon(Icons.play_arrow, color: Colors.black),
                    label: const Text(
                      'Play',
                      style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.info_outline, color: Colors.white),
                    label: const Text('Info', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),
          ],
        );
      },
      options: CarouselOptions(
        height: 500, // Tinggi Banner
        viewportFraction: 1.0,
        autoPlay: true,
        autoPlayInterval: const Duration(seconds: 5),
        enlargeCenterPage: false,
      ),
    );
  }
}