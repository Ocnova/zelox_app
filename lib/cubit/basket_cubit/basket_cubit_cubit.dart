import 'package:zelox_app/model/basket_item.dart';
import 'package:zelox_app/service/api_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BasketCubit extends Cubit<BasketState> {
  final ApiService _apiService = ApiService();

  BasketCubit() : super(BasketStateInitial());

  Future<void> loadBasket() async {
    try {
      emit(BasketStateLoading());

      final items = await _apiService.getBasketItems();

      if (items.isEmpty) {
        emit(BasketStateInitial());
      } else {
        emit(BasketStateLoaded(items: items));
      }
    } catch (e) {
      emit(BasketStateError(message: "Basketni yuklashda xatolik: $e"));

      Future.delayed(Duration(seconds: 2), () {
        emit(BasketStateInitial());
      });
    }
  }

  void addItemToBasket(BasketItem item) {
    if (state is BasketStateInitial) {
      emit(BasketStateLoading());
    }

    if (state is BasketStateLoaded || state is BasketStateLoading) {
      final List<BasketItem> updatedItems = (state is BasketStateLoaded)
          ? List.from((state as BasketStateLoaded).items)
          : [];

      final existingIndex = updatedItems.indexWhere((i) => i.id == item.id);

      if (existingIndex != -1) {
        final existingItem = updatedItems[existingIndex];
        updatedItems[existingIndex] = existingItem.copyWith(
          quantity: existingItem.quantity + 1,
        );
      } else {
        updatedItems.add(item);
      }

      emit(BasketStateLoaded(items: updatedItems));
    } else {
      emit(BasketStateLoaded(items: [item]));
    }
  }

  void removeItemFromBasket(String itemId) {
    if (state is BasketStateLoaded) {
      final currentState = state as BasketStateLoaded;
      final List<BasketItem> updatedItems = List.from(currentState.items)
        ..removeWhere((item) => item.id == itemId);

      if (updatedItems.isEmpty) {
        emit(BasketStateInitial());
      } else {
        emit(BasketStateLoaded(items: updatedItems));
      }
    }
  }

  void increaseQuantity(String itemId) {
    if (state is BasketStateLoaded) {
      final currentState = state as BasketStateLoaded;
      final List<BasketItem> updatedItems = currentState.items.map((item) {
        if (item.id == itemId) {
          return item.copyWith(quantity: item.quantity + 1);
        }
        return item;
      }).toList();

      emit(BasketStateLoaded(items: updatedItems));
    }
  }

  void decreaseQuantity(String itemId) {
    if (state is BasketStateLoaded) {
      final currentState = state as BasketStateLoaded;

      List<BasketItem> updatedItems = currentState.items.map((item) {
        if (item.id == itemId && item.quantity > 1) {
          return item.copyWith(quantity: item.quantity - 1);
        }
        return item;
      }).toList();

      if (updatedItems.isEmpty) {
        emit(BasketStateInitial());
      } else {
        emit(BasketStateLoaded(items: updatedItems));
      }
    }
  }

  void checkout() {
    emit(BasketStateInitial());
  }

  void clearBasket() {
    emit(BasketStateInitial());
  }

  double calculateSubtotal() {
    if (state is BasketStateLoaded) {
      final currentState = state as BasketStateLoaded;
      return currentState.items.fold(
        0.0,
        (sum, item) => sum + (item.price * item.quantity),
      );
    }
    return 0.0;
  }
}

abstract class BasketState {
  String get message => "";
}

class BasketStateInitial extends BasketState {}

class BasketStateLoading extends BasketState {}

class BasketStateLoaded extends BasketState {
  final List<BasketItem> items;

  BasketStateLoaded({required this.items});
}

class BasketStateError extends BasketState {
  @override
  final String message;

  BasketStateError({required this.message});
}
