import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/providers/api_provider.dart';
import '../../data/repositories/movie_repository.dart';
import '../../logic/cubit/movie_list_cubit.dart';
import '../../logic/cubit/movie._list_state.dart';
import '../widgets/movie_card.dart';
import '../widgets/loading_widget.dart';
import '../../presentation/pages/detail_page.dart';
import '../../presentation/pages/search_page.dart';

class HomePage extends StatelessWidget {
  final bool trending;
  const HomePage({this.trending = false, super.key});

  @override
  Widget build(BuildContext context) {
    final repo = MovieRepository(ApiProvider());

    return BlocProvider(
      create: (_) => MovieListCubit(repository: repo, trending: trending)..fetchFirst(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(trending ? 'Tendencias' : 'Populares'),
          actions: [
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchPage())),
            )
          ],
        ),
        body: BlocBuilder<MovieListCubit, MovieListState>(
          builder: (context, state) {
            if (state is MovieListLoading) return const LoadingWidget(message: 'Cargando...');
            if (state is MovieListError) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Error: ${state.message}'),
                    const SizedBox(height: 8),
                    ElevatedButton(onPressed: () => context.read<MovieListCubit>().fetchFirst(), child: const Text('Reintentar'))
                  ],
                ),
              );
            }
            if (state is MovieListEmpty) return const Center(child: Text('No hay resultados'));
            if (state is MovieListLoaded) {
              return NotificationListener<ScrollNotification>(
                onNotification: (scrollInfo) {
                  if (!state.hasReachedMax && scrollInfo.metrics.pixels >= scrollInfo.metrics.maxScrollExtent - 200) {
                    context.read<MovieListCubit>().fetchMore();
                  }
                  return false;
                },
                child: GridView.builder(
                  padding: const EdgeInsets.all(8),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.6, crossAxisSpacing: 8, mainAxisSpacing: 8),
                  itemCount: state.movies.length + (state.hasReachedMax ? 0 : 1),
                  itemBuilder: (context, index) {
                    if (index >= state.movies.length) {
                      // loader to indicate more
                      return const Center(child: CircularProgressIndicator());
                    }
                    final movie = state.movies[index];
                    return MovieCard(movie: movie, onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(id: movie.id)));
                    });
                  },
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}