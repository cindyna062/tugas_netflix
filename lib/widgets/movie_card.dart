import 'package:flutter/material.dart';

class MovieCard extends StatelessWidget {
  final bool isOriginals;

  const MovieCard({super.key, this.isOriginals = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isOriginals ? 180 : 130, // Lebar card tergantung jenis
      height: isOriginals ? 280 : 200, // Tinggi card tergantung jenis
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(isOriginals ? 4 : 5),
        color: Colors.grey.shade800, // Warna placeholder
        // Untuk gambar sungguhan, gunakan Image.network() atau Image.asset()
      ),
      child: Center(
        child: Text(
          isOriginals ? 'NETFLIX\nORIGINAL' : 'POSTER', 
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white70,
            fontWeight: isOriginals ? FontWeight.bold : FontWeight.normal
          )
        ),
      ),
    );
  }
}