import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/providers/api_provider.dart';
import '../../data/repositories/movie_repository.dart';
import '../../logic/cubit/search_cubit.dart';
import '../../logic/cubit/search_state.dart';
import '../widgets/movie_card.dart';
import '../widgets/loading_widget.dart';
import 'detail_page.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = MovieRepository(ApiProvider());
    return BlocProvider(
      create: (_) => SearchCubit(repo),
      child: Scaffold(
        appBar: AppBar(title: const Text('Buscar')),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: _SearchInput(),
            ),
            Expanded(child: _SearchResults()),
          ],
        ),
      ),
    );
  }
}

class _SearchInput extends StatefulWidget {
  @override
  State<_SearchInput> createState() => _SearchInputState();
}

class _SearchInputState extends State<_SearchInput> {
  final controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Expanded(
        child: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'Buscar película...', border: OutlineInputBorder()),
        ),
      ),
      const SizedBox(width: 8),
      ElevatedButton(onPressed: () {
        context.read<SearchCubit>().search(controller.text);
      }, child: const Text('Ir'))
    ]);
  }
}

class _SearchResults extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) {
        if (state is SearchInitial) {
          return const Center(child: Text('Busca una película'));
        }
        if (state is SearchLoading) return const LoadingWidget(message: 'Buscando...');
        if (state is SearchError) {
          return Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text('Error: ${state.message}'),
              ElevatedButton(onPressed: () => context.read<SearchCubit>().search(''), child: const Text('Reintentar'))
            ]),
          );
        }
        if (state is SearchEmpty) return const Center(child: Text('No se encontraron resultados'));
        if (state is SearchLoaded) {
          return NotificationListener<ScrollNotification>(
            onNotification: (scrollInfo) {
              if (!state.hasReachedMax && scrollInfo.metrics.pixels >= scrollInfo.metrics.maxScrollExtent - 200) {
                context.read<SearchCubit>().loadMore();
              }
              return false;
            },
            child: GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.6, crossAxisSpacing: 8, mainAxisSpacing: 8),
              itemCount: state.movies.length + (state.hasReachedMax ? 0 : 1),
              itemBuilder: (context, index) {
                if (index >= state.movies.length) return const Center(child: CircularProgressIndicator());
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
    );
  }
}