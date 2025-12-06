import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../../data/models/movie_model.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback onTap;

  const MovieCard({required this.movie, required this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: 140,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            movie.posterPath != null
                ? CachedNetworkImage(
                    imageUrl: '${Constants.imageBase}${movie.posterPath}',
                    height: 200,
                    fit: BoxFit.cover,
                  )
                : Container(height: 200, color: Colors.grey, child: const Icon(Icons.movie)),
            const SizedBox(height: 8),
            Text(movie.title, maxLines: 2, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.star, size: 14),
                const SizedBox(width: 4),
                Text(movie.rating.toString()),
              ],
            )
          ],
        ),
      ),
    );
  }
}