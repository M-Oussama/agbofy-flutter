import '/models/Category.dart';

class SearchPayloadParam {
  Category? category;
  String? searchKey;

  SearchPayloadParam({this.category, this.searchKey});
}
