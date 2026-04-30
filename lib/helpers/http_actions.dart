import 'package:dio/dio.dart';

Future<List> getFakeApi() async {
  Dio dio = Dio();
  Response response = await dio.get('https://dummyjson.com/recipes');
  return response.data['recipes'];
}
