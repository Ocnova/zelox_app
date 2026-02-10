import 'package:zelox_app/model/basket_item.dart';
import 'package:flutter/material.dart';

@immutable
sealed class BasketState {
  String get message => "";
}

class BasketStateInitial extends BasketState {
  @override
  String get message => "Initial basket state";
}

class BasketStateLoading extends BasketState {
  @override
  String get message => "Loading basket items...";
}

class BasketStateLoaded extends BasketState {
  final List<BasketItem> items;

  BasketStateLoaded({required this.items});

  @override
  String get message => "${items.length} items in basket";

  BasketStateLoaded copyWith({List<BasketItem>? items}) {
    return BasketStateLoaded(items: items ?? this.items);
  }

  bool get isEmpty => items.isEmpty;

  int get totalItemsCount {
    return items.fold(0, (sum, item) => sum + item.quantity);
  }

  
  double get subtotal {
    return items.fold(0.0, (sum, item) => sum + (item.price * item.quantity));
  }

  double get shippingFee {
    return subtotal > 2250 ? 0.0 : 20.0;
  }

  double get total {
    return subtotal + shippingFee;
  }
}

class BasketStateError extends BasketState {
  final String errorMessage;

  BasketStateError(this.errorMessage);

  @override
  String get message => errorMessage;
}

abstract class BasketEvent {}

class AddItemToBasket extends BasketEvent {
  final BasketItem item;

  AddItemToBasket(this.item);
}

class RemoveItemFromBasket extends BasketEvent {
  final String itemId;

  RemoveItemFromBasket(this.itemId);
}

class UpdateItemQuantity extends BasketEvent {
  final String itemId;
  final int newQuantity;

  UpdateItemQuantity(this.itemId, this.newQuantity);
}

class ClearBasket extends BasketEvent {}
