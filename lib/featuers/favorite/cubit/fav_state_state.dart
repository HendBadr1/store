import '../../home/models/lap_model.dart';

abstract class FavoritesState {}

class FavoritesInitial extends FavoritesState {}

class FavoritesLoading extends FavoritesState {}

class FavoritesAdd extends FavoritesState {}

class FavSucessState extends FavoritesState {
  final List<LapModel> list;

  FavSucessState({required this.list});
}

class FavFailureState extends FavoritesState {}
