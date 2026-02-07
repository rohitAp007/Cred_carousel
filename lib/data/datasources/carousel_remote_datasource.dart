import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/api_constants.dart';
import '../models/api_response_model.dart';
import '../models/card_model.dart';

/// Abstract class for remote data source
abstract class CarouselRemoteDataSource {
  Future<List<CardModel>> fetchCards();
}

/// Implementation of remote data source
class CarouselRemoteDataSourceImpl implements CarouselRemoteDataSource {
  final http.Client client;
  
  CarouselRemoteDataSourceImpl({required this.client});
  
  @override
  Future<List<CardModel>> fetchCards() async {
    try {
      // Fetch from both endpoints in parallel
      final responses = await Future.wait([
        client.get(
          Uri.parse(ApiConstants.endpoint1),
        ).timeout(ApiConstants.timeoutDuration),
        client.get(
          Uri.parse(ApiConstants.endpoint2),
        ).timeout(ApiConstants.timeoutDuration),
      ]);
      
      final allCards = <CardModel>[];
      
      // Process each response
      for (final response in responses) {
        // ignore: avoid_print
        print('Response status: ${response.statusCode}');
        if (response.statusCode == 200) {
          final jsonData = json.decode(response.body) as Map<String, dynamic>;
          // ignore: avoid_print
          print('Parsing JSON...');
          final apiResponse = ApiResponseModel.fromJson(jsonData);
          // ignore: avoid_print
          print('Found ${apiResponse.childList.length} cards');
          allCards.addAll(apiResponse.childList);
        } else {
          throw Exception(
            'Failed to load cards. Status code: ${response.statusCode}',
          );
        }
      }
      
      // ignore: avoid_print
      print('Total cards fetched: ${allCards.length}');
      return allCards;
    } catch (e) {
      // ignore: avoid_print
      print('ERROR fetching cards: $e');
      throw Exception('Error fetching cards: $e');
    }
  }
}
