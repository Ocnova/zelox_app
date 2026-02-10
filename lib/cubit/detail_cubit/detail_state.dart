
import 'package:flutter/foundation.dart';


abstract class DetailState {
  const DetailState();
}

class DetailStateInitial extends DetailState {
  const DetailStateInitial();
}

class DetailStateLoading extends DetailState {
  const DetailStateLoading();
}

class DetailStateLoaded extends DetailState {
  final String imageUrl;
  final String title;
  final String selectedColor;
  final String selectedSize;
  final bool isSaved;
  final double price;
  final double rating;
  final List<String> availableColors;
  final List<String> availableSizes;
  final List<String> additionalImages;

  const DetailStateLoaded({
    required this.imageUrl,
    required this.title,
    required this.selectedColor,
    required this.selectedSize,
    required this.isSaved,
    this.price = 1500.0,
    this.rating = 4.7,
    this.availableColors = const ["BEIGE", "BLACK", "WHITE", "RED", "BLUE"],
    this.availableSizes = const ["XS", "S", "M", "L", "XL", "XXL"],
    this.additionalImages = const [],
  });

  String get formattedPrice => "\$ ${price.toStringAsFixed(0)}";

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is DetailStateLoaded &&
        other.imageUrl == imageUrl &&
        other.title == title &&
        other.selectedColor == selectedColor &&
        other.selectedSize == selectedSize &&
        other.isSaved == isSaved &&
        other.price == price &&
        other.rating == rating &&
        listEquals(other.availableColors, availableColors) &&
        listEquals(other.availableSizes, availableSizes) &&
        listEquals(other.additionalImages, additionalImages);
  }

  @override
  int get hashCode {
    return imageUrl.hashCode ^
        title.hashCode ^
        selectedColor.hashCode ^
        selectedSize.hashCode ^
        isSaved.hashCode ^
        price.hashCode ^
        rating.hashCode ^
        availableColors.hashCode ^
        availableSizes.hashCode ^
        additionalImages.hashCode;
  }
}

class DetailStateError extends DetailState {
  final String message;
  
  const DetailStateError(this.message);
  
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    
    return other is DetailStateError &&
        other.message == message;
  }
  
  @override
  int get hashCode => message.hashCode;
}