import 'package:bloc/bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesCubit extends Cubit<List<int>> {
  FavoritesCubit() : super([]) {
    _load();
  }
  static const String key = 'favorites_ids';

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(key) ?? [];
    emit(list.map((e) => int.parse(e)).toList());
  }

  Future<void> toggleFavorite(int id) async {
    final prefs = await SharedPreferences.getInstance();
    final current = List<int>.from(state);
    if (current.contains(id)) {
      current.remove(id);
    } else {
      current.add(id);
    }
    await prefs.setStringList(key, current.map((e) => e.toString()).toList());
    emit(current);
  }

  bool isFavorite(int id) {
    return state.contains(id);
  }
}