
class OSMdata {
  final String displayname;
  final String? country_code;
  final String? country;
  final String? road;
  final String? state;
  final String? suburb;
  final String? postcode;
  final String? city;
  final double lat;
  final double lon;

  //"address":{"suburb":"Deux Plateaux","city":"Cocody","state":"Abidjan","ISO3166-2-lvl4":"CI-AB","country":"Côte d’Ivoire","country_code":"ci"}
  OSMdata(
      {this.country_code,
        this.country,
        this.road,
        this.state,
        this.suburb,
        this.city,
        this.postcode,
        required this.displayname,
        required this.lat,
        required this.lon});

  @override
  String toString() {
    return '$displayname, $lat, $lon, $country_code, $country, $city, $postcode, $road, $state, $suburb';
  }

  @override
  bool operator ==(Object other) {
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is OSMdata &&
        other.displayname == displayname &&
        other.postcode == postcode;
  }

  @override
  int get hashCode => Object.hash(displayname, lat, lon, postcode);
}