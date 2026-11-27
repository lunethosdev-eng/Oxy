import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import '../../core/constants/api_constants.dart';
import '../../data/models/anime_model.dart';

abstract class AnimeState {}
class AnimeInitial extends AnimeState {}
class AnimeLoading extends AnimeState {}
class AnimeLoaded extends AnimeState {
  final List<AnimeEpisode> episodes;
  AnimeLoaded(this.episodes);
}
class AnimeError extends AnimeState {
  final String message;
  AnimeError(this.message);
}

class AnimeCubit extends Cubit<AnimeState> {
  AnimeCubit() : super(AnimeInitial());

  final Dio _dio = Dio();

  Future<void> fetchLatestEpisodes() async {
    emit(AnimeLoading());
    try {
      final response = await _dio.get(ApiConstants.latestEpisodesEndpoint);
      if (response.statusCode == 200 && response.data['success'] == true) {
        final List data = response.data['data'];
        final episodes = data.map((e) => AnimeEpisode.fromJson(e)).toList();
        emit(AnimeLoaded(episodes));
      } else {
        emit(AnimeError("No se pudieron cargar los episodios"));
      }
    } catch (e) {
      emit(AnimeError("Error de conexión: ${e.toString()}"));
    }
  }
}
