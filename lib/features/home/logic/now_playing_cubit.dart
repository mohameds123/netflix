import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recordednetfixapp/features/home/data/movies_model.dart';
import 'package:recordednetfixapp/features/home/logic/now_playing_state.dart';

class NowPlayingCubit extends Cubit<NowPlayingStates> {
  NowPlayingCubit() : super(NowPlayingInitialState());
  Dio dio = Dio();

  Future getNowPlayingMovies() async {
    emit(NowPlayingLoadingState());
    try {
      final response = await dio.get(
        "https://api.themoviedb.org/3/movie/now_playing?api_key=87903828b97a85b50c60fb3bbd960c55",
      );
      if (response.statusCode == 200) {
        final result = MoviesModel.fromJson(response.data);
        emit(NowPlayingSuccessState(data: result));
      }
    } catch (e) {
      print("=====Now Playing Error $e");
      emit(NowPlayingErrorState(errorMessage: e.toString()));
    }
  }
}
