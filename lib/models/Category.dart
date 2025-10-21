/**
 * {"createdAt":"2024-01-13T17:09:33.952Z","deleted":false,"deletedAt":null,"id":"8c6a460b-8c53-47e6-ae9c-8c9c2e966f95","isActive":true,"lastUpdated":null,"shopId":"3b8dcbc5-058b-445f-b72d-c38788c0249a","name":{"fr":"Smartphones"},"description":{"fr":"Smatphone"},"parentId":null,"image":"https://res.cloudinary.com/neiba-io/image/upload/v1705165773/agbofy/dev/categories/zhtmccaxfimwoxddvutx.jpg","parent":null}
 */
class Category {
  String? id;
  Map<String, dynamic>? name;
  Map<String, dynamic>? description;
  String? image;
  Category? parent;

  Category({
    this.id,
    this.name,
    this.description,
    this.image,
    this.parent,
  });

  Category.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    image = json['image'];
    parent =
        json['parent'] != null ? new Category.fromJson(json['parent']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    //data['id'] = this.id;
    data['name'] = this.name;
    data['description'] = this.description;
    data['image'] = this.image;
    if (this.parent != null) {
      data['parent'] = this.parent!.toJson();
    }
    return data;
  }
}
