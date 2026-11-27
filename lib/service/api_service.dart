import 'package:dio/dio.dart';
import 'package:task/model/user.dart';

class ApiService {
  final Dio dio = Dio();
  final url = 'https://picsum.photos/v2/list';

  Future<List<User>> getUser() async {
    try {
      final response = await dio.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;

        return data.map((e) => User.fromJson(e)).toList();
      } else {
        throw Exception('error');
      }
    } catch (e) {
      print('errr $e');
      return [];
    }
  }
}
