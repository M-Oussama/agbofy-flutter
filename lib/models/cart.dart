import 'article.dart';

/**
    {@Article article,int quantity}
 */
class Cart {
  Article article;
  int quantity;

  Cart({required this.article, required this.quantity});

  Map<String, dynamic> toJson() {
    return {
      "article": article.toJson(),
      "quantity": quantity,
    };
  }

  factory Cart.fromJson(Map<String, dynamic> json) {
    return Cart(
      article: Article.fromJson(json["article"]),
      quantity: json["quantity"],
    );
  }
}
