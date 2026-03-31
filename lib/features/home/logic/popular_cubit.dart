import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recordednetfixapp/features/home/data/movies_model.dart';
import 'package:recordednetfixapp/features/home/logic/popular_state.dart';

class PopularCubit extends Cubit<PopularStates> {
  PopularCubit() : super(PopularInitialState());
  Dio dio = Dio();

  Future getPopularMovies() async {
    emit(PopularLoadingState());
    try {
      final response = await dio.get(
        "https://api.themoviedb.org/3/movie/popular?api_key=87903828b97a85b50c60fb3bbd960c55",
      );
      if (response.statusCode == 200) {
        final result = MoviesModel.fromJson(response.data);
        emit(PopularSuccessState(data: result));
      }
    } catch (e) {
      print("=====Now Playing Error $e");
      emit(PopularErrorState(errorMessage: e.toString()));
    }
  }
}
