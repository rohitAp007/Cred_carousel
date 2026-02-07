import 'card_model.dart';

/// API response wrapper model
class ApiResponseModel {
  final List<CardModel> childList;
  
  const ApiResponseModel({required this.childList});
  
  /// Create from JSON
  factory ApiResponseModel.fromJson(Map<String, dynamic> json) {
    final templateProps = json['template_properties'] as Map<String, dynamic>? ?? {};
    final childListJson = templateProps['child_list'] as List? ?? [];
    
    final cards = childListJson
        .map((item) => CardModel.fromJson(item as Map<String, dynamic>))
        .toList();
    
    return ApiResponseModel(childList: cards);
  }
}
