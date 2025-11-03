import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'movie_card.dart';

class ContentList extends StatelessWidget {
  final String title;
  final bool isOriginals; 

  const ContentList({
    super.key, 
    required this.title, 
    this.isOriginals = false
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Judul Baris
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        
        // Daftar Film Horizontal dengan CarouselSlider
        CarouselSlider.builder(
          itemCount: 15, // Jumlah item dummy
          itemBuilder: (context, index, realIndex) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: MovieCard(isOriginals: isOriginals),
            );
          },
          options: CarouselOptions(
            height: isOriginals ? 280 : 200, // Tinggi baris film
            viewportFraction: isOriginals ? 0.5 : 0.35, // Lebar card (Originals lebih besar)
            initialPage: 0,
            enableInfiniteScroll: false, // Gulir tidak berulang
            scrollDirection: Axis.horizontal,
            padEnds: false, // Tidak ada padding di awal/akhir
          ),
        ),
        const SizedBox(height: 15),
      ],
    );
  }
}