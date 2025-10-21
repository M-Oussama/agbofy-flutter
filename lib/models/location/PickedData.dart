
import 'LatLong.dart';

class PickedData {
  final LatLong latLong;
  final String address;
  final String postcode;
  final String city;
  final String state;
  final String country;
  final String country_code;

  const PickedData({
    required this.latLong,
    required this.address,
    required this.postcode,
    required this.city,
    required this.state,
    required this.country,
    required this.country_code,
  }); //<editor-fold desc="Data Methods">

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          (other is PickedData &&
              runtimeType == other.runtimeType &&
              latLong == other.latLong &&
              address == other.address);

  @override
  int get hashCode => latLong.hashCode ^ address.hashCode;

  @override
  String toString() {
    return 'PickedData ${toMap()}';
  }

  PickedData copyWith({
    LatLong? latLong,
    String? address,
    String? suburb,
    String? city,
    String? state,
    String? country,
    String? country_code,
  }) {
    return PickedData(
      latLong: latLong ?? this.latLong,
      address: address ?? this.address,
      postcode: postcode ?? this.postcode,
      city: city ?? this.city,
      state: state ?? this.state,
      country: country ?? this.country,
      country_code: country_code ?? this.country_code,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'latLong': this.latLong,
      'address': this.address,
      'postcode': this.postcode,
      'city': this.city,
      'state': this.state,
      'country': this.country,
      'country_code': this.country_code,
    };
  }

  factory PickedData.fromMap(Map<String, dynamic> map) {
    return PickedData(
      latLong: map['latLong'] as LatLong,
      address: map['address'] as String,
      postcode: map['postcode'] as String,
      city: map['city'] as String,
      state: map['state'] as String,
      country: map['country'] as String,
      country_code: map['country_code'] as String,
    );
  }

//</editor-fold>
}
