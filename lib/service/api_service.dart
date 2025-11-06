import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:wethere_app/api/api_endpoints.dart';
import 'package:wethere_app/model/wether_model.dart';
import 'package:wethere_app/utilities/wether_list.dart';

Future<void> fetchWetherData(String city) async {
  final url = Uri.parse(
    '${ApiEndpoints().baseURL}q=$city&appid=${ApiEndpoints().apiKey}&units=metric',
  );
  final response = await http.get(url);
  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    print(data);

    final weather = WeathereData.fromJson(data);
    weathereDataList.clear();
    weathereDataList.add(weather);

    print(weathereDataList);
  } else {
    print('failed fetching data ${response.statusCode}');
  }
}
