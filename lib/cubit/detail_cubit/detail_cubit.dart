import 'package:flutter_bloc/flutter_bloc.dart';

class DetailCubit extends Cubit<DetailState> {
  DetailCubit() : super(DetailStateInitial());

  void changeColor(String newColor) {
    final currentState = state as DetailStateLoaded;
    emit(currentState.copyWith(selectedColor: newColor));
  }
  

  void changeSize(String newSize) {
    final currentState = state as DetailStateLoaded;
    emit(currentState.copyWith(selectedSize: newSize));
  }
  
  void toggleSave() {
    final currentState = state as DetailStateLoaded;
    emit(currentState.copyWith(isSaved: !currentState.isSaved));
  }
  

  void loadProduct(String img, String title) {
    emit(DetailStateLoaded(
      imageUrl: img,
      title: title,
      selectedColor: "BEIGE",
      selectedSize: "MEDIUM",
      isSaved: false,
    ));
  }
}

abstract class DetailState {
  String get message => "";

}

class DetailStateInitial extends DetailState {}

class DetailStateLoaded extends DetailState {
  final String imageUrl;
  final String title;
  final String selectedColor;
  final String selectedSize;
  final bool isSaved;
  
  DetailStateLoaded({
    required this.imageUrl,
    required this.title,
    required this.selectedColor,
    required this.selectedSize,
    required this.isSaved,
  });
  
  DetailStateLoaded copyWith({
    String? imageUrl,
    String? title,
    String? selectedColor,
    String? selectedSize,
    bool? isSaved,
  }) {
    return DetailStateLoaded(
      imageUrl: imageUrl ?? this.imageUrl,
      title: title ?? this.title,
      selectedColor: selectedColor ?? this.selectedColor,
      selectedSize: selectedSize ?? this.selectedSize,
      isSaved: isSaved ?? this.isSaved,
    );
  }
}