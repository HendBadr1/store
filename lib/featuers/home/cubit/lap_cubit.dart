import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../data/lab_data.dart';
import '../models/lap_model.dart';

part 'lap_state.dart';

class LapCubit extends Cubit<LapState> {
  LapCubit() : super(LapInitial());

  CategoryData data = CategoryData();

  Future<void> fetchLapsCubit() async {
    emit(LapLoading());
    try {
      final laptops = await data.getData();
      emit(LapSuccess(laptops: laptops));
    } catch (e) {
      emit(LapFail());
    }
  }
}
