import 'package:flutter/material.dart';
import 'package:movies_app/models/List_movies.dart';
import 'package:movies_app/screens/widgets/cardItem.dart';

class NetworkMovieGridCard extends StatelessWidget {
  final Movies movie;
  final VoidCallback? onTap;

  const NetworkMovieGridCard({super.key, required this.movie, this.onTap});

  @override
  Widget build(BuildContext context) {
    final imageUrl = movie.mediumCoverImage ?? movie.largeCoverImage ?? '';

    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 0.7,

              child: 
              
              MovieCard(movie: movie),
            
          
            ),
          ],
        ),
      ),
    );
  }
}
