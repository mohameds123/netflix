import 'package:recordednetfixapp/features/home/data/movies_model.dart';

class PopularStates {}

class PopularInitialState extends PopularStates {}

class PopularLoadingState extends PopularStates {}

class PopularSuccessState extends PopularStates {
  MoviesModel data;
  PopularSuccessState({required this.data});
}

class PopularErrorState extends PopularStates {
  final String errorMessage;
  PopularErrorState({required this.errorMessage});
}