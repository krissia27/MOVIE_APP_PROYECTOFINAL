import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/providers/api_provider.dart';
import '../../data/repositories/movie_repository.dart';
import '../../logic/cubit/detail_cubit.dart';
import '../../logic/cubit/detail_state.dart';
import '../../logic/cubit/favorites_cubit.dart';
import '../widgets/loading_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/constants.dart';

class DetailPage extends StatelessWidget {
  final int id;
  const DetailPage({required this.id, super.key});

  @override
  Widget build(BuildContext context) {
    final repo = MovieRepository(ApiProvider());
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => DetailCubit(repo)..fetchDetail(id)),
        BlocProvider(create: (_) => FavoritesCubit()),
      ],
      child: Scaffold(
        appBar: AppBar(title: const Text('Detalle')),
        body: BlocBuilder<DetailCubit, DetailState>(
          builder: (context, state) {
            if (state is DetailLoading) return const LoadingWidget(message: 'Cargando detalle...');
            if (state is DetailError) {
              return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                Text('Error: ${state.message}'),
                ElevatedButton(onPressed: () => context.read<DetailCubit>().fetchDetail(id), child: const Text('Reintentar'))
              ]));
            }
            if (state is DetailLoaded) {
              final movie = state.movie;
              final favCubit = context.watch<FavoritesCubit>();
              final isFav = favCubit.isFavorite(movie.id);
              return SingleChildScrollView(
                padding: const EdgeInsets.all(12),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Center(
                    child: movie.posterPath != null
                        ? CachedNetworkImage(imageUrl: '${Constants.imageBase}${movie.posterPath}', height: 350)
                        : Container(height: 350, color: Colors.grey, child: const Icon(Icons.movie, size: 80)),
                  ),
                  const SizedBox(height: 12),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Expanded(child: Text(movie.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
                    IconButton(
                      icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: Colors.red),
                      onPressed: () => context.read<FavoritesCubit>().toggleFavorite(movie.id),
                    )
                  ]),
                  const SizedBox(height: 8),
                  Row(children: [
                    const Icon(Icons.star),
                    const SizedBox(width: 6),
                    Text(movie.rating.toString()),
                    const SizedBox(width: 12),
                    if (movie.releaseDate != null) Text(movie.releaseDate!)
                  ]),
                  const SizedBox(height: 12),
                  if (movie.genres.isNotEmpty) Text('Géneros: ${movie.genres.join(', ')}'),
                  const SizedBox(height: 12),
                  const Text('Sinopsis', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(movie.overview ?? 'Sin descripción'),
                ]),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
