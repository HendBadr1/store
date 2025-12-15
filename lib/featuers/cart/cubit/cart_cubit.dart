import 'dart:async';

import 'package:bloc/bloc.dart';
import '../../../../core/helper/cash_helper.dart';
import '../data/cart_data.dart';
import 'cubit_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  final CartData cartData = CartData();

  Future<void> addcartcubit({required String productId}) async {
    String? nationalId = Cash.getDta(key: 'nationalId');
    print("🟢 nationalId from cache: $nationalId");

    if (nationalId != null && nationalId.isNotEmpty) {
      final bool success = await cartData.addCart(productId: productId, nationalId: nationalId);
      if (success) {
        await Future.delayed(const Duration(milliseconds: 500));
        await getcartcubit();
      } else {
        emit(CartFail());
      }
    } else {
      print("❌ No nationalId found in cache");
      emit(CartFail());
    }
  }

  Future<void> getcartcubit() async {
    emit(CartLoading());

    String? nationalId = Cash.getDta(key: 'nationalId');
    print("🟢 Getting cart for nationalId: $nationalId");

    if (nationalId != null && nationalId.isNotEmpty) {
      final carts = await cartData.getCart(nationalId: nationalId);
      if (carts != null) {
        emit(CartSuccess(carts: carts));
      } else {
        print("⚠️ Cart failed to load");
        emit(CartFail());
      }
    } else {
      print("❌ Invalid nationalId");
      emit(CartFail());
    }
  }
}
