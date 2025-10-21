import 'dart:convert';

class ClientNotifications {    
  final String? items;

  ClientNotifications({
    this.items, 
    
  });

String toJson() => json.encode(toMap());
factory ClientNotifications.fromJson(String str) => ClientNotifications.fromMap(json.decode(str)); 

  Map<String, dynamic> toMap() => { 
        "items": items,
      };

    factory ClientNotifications.fromMap(Map<String, dynamic> json) => ClientNotifications(
          items: json["items"],
      );
}


