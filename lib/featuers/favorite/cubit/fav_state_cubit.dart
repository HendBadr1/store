import 'dart:async';

import 'package:bloc/bloc.dart';

import '../../../core/helper/cash_helper.dart';
import '../../home/models/lap_model.dart';
import '../data/fav_data.dart';
import 'fav_state_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavRepo favRepo = FavRepo();

  FavoritesCubit() : super(FavoritesInitial());

  Future<void> addFavCubit({required String productId}) async {
    String? nationalId = Cash.getDta(key: 'nationalId');
    if (nationalId != null && nationalId.isNotEmpty) {
      final bool success = await favRepo.addToFav(productId: productId, nationalId: nationalId);
      if (success) {
        await Future.delayed(const Duration(milliseconds: 500));
        await getfavcubit(); // Refresh the list after adding
      } else {
        emit(FavFailureState());
      }
    } else {
      emit(FavFailureState());
    }
  }

  Future<void> getfavcubit() async {
    emit(FavoritesLoading());
    String? nationalId = Cash.getDta(key: 'nationalId');
    if (nationalId != null && nationalId.isNotEmpty) {
      List<LapModel>? list = await favRepo.getFav(nationalId: nationalId);
      if (list != null) {
        emit(FavSucessState(list: list));
      } else {
        emit(FavFailureState()); // Emit failure only on error
      }
    } else {
      emit(FavFailureState());
    }
  }
}
