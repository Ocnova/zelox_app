import 'package:zelox_app/model/clothes_models.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeStateError extends HomeState {
  final String message;
  HomeStateError(this.message);
}

class HomeScreensLoading extends HomeState {}

class HomeStateSuccesfully extends HomeState {
  final GetClothes getClothes;
  HomeStateSuccesfully(this.getClothes);
}
