
import 'package:dio/dio.dart';


import '../models/lap_model.dart';

class CategoryData {
  final Dio dio = Dio();

  Future<List<LapModel>> getData() async {
    var response = await dio.get("https://elwekala.onrender.com/product/Laptops");

    List data = response.data["product"];


  List< LapModel>  list=    data.map((item) => LapModel.fromJson(item)).toList();
  return  list;
  }
}