

import '../model/cart_model.dart';

sealed class CartState {}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartAddSuccess extends CartState {}

class CartSuccess extends CartState {
  final List<CartModel> carts;
  CartSuccess({required this.carts});
}

class CartFail extends CartState {}
