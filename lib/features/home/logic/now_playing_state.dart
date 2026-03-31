import 'package:recordednetfixapp/features/home/data/movies_model.dart';

class NowPlayingStates {}

class NowPlayingInitialState extends NowPlayingStates {}

class NowPlayingLoadingState extends NowPlayingStates {}

class NowPlayingSuccessState extends NowPlayingStates {
  MoviesModel data;
  NowPlayingSuccessState({required this.data});
}

class NowPlayingErrorState extends NowPlayingStates {
  final String errorMessage;
  NowPlayingErrorState({required this.errorMessage});
}