import '/models/Shop.dart';

/**
 * {createdAt: 2024-01-12T17:18:42.543Z, deleted: false, deletedAt: null, id: 6d911ed6-bcf9-407b-a4b9-b2075dec2496, isActive: true, lastUpdated: null, shopId: 3b8dcbc5-058b-445f-b72d-c38788c0249a, quantity: null, price: null, name: {fr: Tout pour l'électroménager}, description: {fr: null}, kindsIds: null, stockIds: null, notesAndCommentsIds: null, abusesIds: null, images: [https://res.cloudinary.com/neiba-io/image/upload/v1705079921/agbofy/dev/articles/lmqafxhz2ksfbwsvcglc.jpg], mainCategoryId: df332bf5-746b-47cc-8525-5da14b667ce7, otherCategoryIds: [],}
 */

class Article {
  String? _id;
  Map<String, dynamic>? _name;
  Map<String, dynamic>? _description;
  String? _image;
  int? _price;
  int? _quantity;
  String? _mainCategoryId;
  String? _shopId;
  String? _createdAt;
  String? _updatedAt;
  String? _deletedAt;
  bool? _deleted;
  bool? _isActive;
  List<String>? _kindsIds;
  List<String>? _stockIds;
  List<String>? _notesAndCommentsIds;
  List<String>? _abusesIds;
  List<String>? _otherCategoryIds;
  List<String>? _images;
  Shop? _shop;

  // constructor

  Article(
      {String? id,
      Map<String, dynamic>? name,
      Map<String, dynamic>? description,
      String? image,
      int? price,
      int? quantity,
      String? mainCategoryId,
      String? shopId,
      String? createdAt,
      String? updatedAt,
      String? deletedAt,
      bool? deleted,
      bool? isActive,
      List<String>? kindsIds,
      List<String>? stockIds,
      List<String>? notesAndCommentsIds,
      List<String>? abusesIds,
      List<String>? otherCategoryIds,
      List<String>? images,
      Shop? shop}) {
    _id = id;
    _name = name;
    _description = description;
    _image = image;
    _price = price;
    _quantity = quantity;
    _mainCategoryId = mainCategoryId;
    _shopId = shopId;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _deletedAt = deletedAt;
    _deleted = deleted;
    _isActive = isActive;
    _kindsIds = kindsIds;
    _stockIds = stockIds;
    _notesAndCommentsIds = notesAndCommentsIds;
    _abusesIds = abusesIds;
    _otherCategoryIds = otherCategoryIds;
    _images = images;
    _shop = shop;
  }

  // fromJson

  Article.fromJson(Map<String, dynamic> json) {
    _id = json['id'];
    _name = json['name'];
    _description = json['description'];
    _image = json['image'];
    _price = json['price'];
    _quantity = json['quantity'];
    _mainCategoryId = json['mainCategoryId'];
    _shopId = json['shopId'];
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
    _deletedAt = json['deletedAt'];
    _deleted = json['deleted'];
    _isActive = json['isActive'];
    _kindsIds = json['kindsIds'] == null ? [] : (json['kindsIds'] as List<dynamic>).cast<String>();
    _stockIds = json['stockIds'] == null ? [] : (json['stockIds'] as List<dynamic>).cast<String>();
    _notesAndCommentsIds = (json['notesAndCommentsIds'] == null ? [] : (json['notesAndCommentsIds'] as List<dynamic>)).cast<String>() ;
    _abusesIds = (json['abusesIds'] == null ? [] : (json['abusesIds'] as List<dynamic>).cast<dynamic>()).cast<String>();
    _otherCategoryIds = (json['otherCategoryIds'] == null ? [] : (json['otherCategoryIds'] as List<dynamic>)).cast<String>() ;
    _images = (json['images'] == null ? [] : (json['images'] as List<dynamic>)).cast<String>() ;
    _shop = json['shop'] != null ? Shop.fromJson(json['shop']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = _id;
    data['name'] = _name;
    data['description'] = _description;
    data['image'] = _image;
    data['price'] = _price;
    data['quantity'] = _quantity;
    data['mainCategoryId'] = _mainCategoryId;
    data['shopId'] = _shopId;
    data['createdAt'] = _createdAt;
    data['updatedAt'] = _updatedAt;
    data['deletedAt'] = _deletedAt;
    data['deleted'] = _deleted;
    data['isActive'] = _isActive;
    data['kindsIds'] = _kindsIds;
    data['stockIds'] = _stockIds;
    data['notesAndCommentsIds'] = _notesAndCommentsIds;
    data['abusesIds'] = _abusesIds;
    data['otherCategoryIds'] = _otherCategoryIds;
    data['images'] = _images;
    if (_shop != null) {
      data['shop'] = _shop?.toJson();
    }
    return data;
  }

  // getter all props

  String? get id => _id;

  Map<String, dynamic>? get name => _name;

  Map<String, dynamic>? get description => _description;

  String? get image => _image;

  int? get price => _price;

  int? get quantity => _quantity;

  String? get mainCategoryId => _mainCategoryId;

  String? get shopId => _shopId;

  String? get createdAt => _createdAt;

  String? get updatedAt => _updatedAt;

  String? get deletedAt => _deletedAt;

  bool? get deleted => _deleted;

  bool? get isActive => _isActive;

  List<String>? get kindsIds => _kindsIds;

  List<String>? get stockIds => _stockIds;

  List<String>? get notesAndCommentsIds => _notesAndCommentsIds;

  List<String>? get abusesIds => _abusesIds;

  List<String>? get otherCategoryIds => _otherCategoryIds;

  List<String>? get images => _images;

  Shop? get shop => _shop;

  String getName() => _name?["fr"] ?? "";

  String getDescription() => _description?["fr"] ?? "";
}
