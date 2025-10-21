import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';

import '../constants.dart';
import '../models/location/LatLong.dart';
import '../models/location/OSMdata.dart';
import '../models/location/PickedData.dart';

class AddressChoiceScreen extends StatefulWidget {
  // 48.133337,-1.536361,
  LatLong center = LatLong(5.345317, -4.024429);
  final Color? primaryColor;
  final bool? showZoomButtons;
  String? labelPicker = "Déplacer jusqu'au point de livraison souhaité";
  bool showCityName = false;

  AddressChoiceScreen({
    Key? key,
    this.primaryColor,
    this.showZoomButtons,
    this.showCityName = false,
    this.labelPicker = "Déplacer jusqu'au point de livraison souhaité",
  }) : super(key: key);

  @override
  State<AddressChoiceScreen> createState() => _AddressChoiceScreenState();
}

class _AddressChoiceScreenState extends State<AddressChoiceScreen> {
  final _formKey = GlobalKey<FormState>();
  bool addressSaveField = false;

  //Field
  MapController _mapController = MapController();
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  List<OSMdata> _options = <OSMdata>[];
  Timer? _debounce;

  // for manage search indicator
  bool searchingLocation = false;

  OSMdata? _selectedLocation;

  bool _loading = false;



  void setNameCurrentPosAtInit(LocationData locationData) async {
    var client = Dio();
    double latitude = locationData.latitude ?? widget.center.latitude;
    double longitude = locationData.longitude ?? widget.center.longitude;
    _mapController.move(LatLng(latitude, longitude), 15.0);
    if (kDebugMode) {
      print(latitude);
      print(longitude);
    }
    String url =
        'https://nominatim.openstreetmap.org/reverse?format=json&lat=$latitude&lon=$longitude&zoom=18&addressdetails=1';
    setState(() {
      searchingLocation = true;
    });
    var response = await client.get(url);

    if (kDebugMode) {
      print(response.data);
    }
    var decodedResponse = response.data as Map<dynamic, dynamic>;

    _searchController.text = (widget.showCityName
            ? decodedResponse['address']['city'] ??
                decodedResponse['address']['town'] ??
                decodedResponse['address']['village']
            : decodedResponse['display_name']) ??
        '';
    _selectedLocation = OSMdata(
      lat: latitude,
      lon: longitude,
      displayname: decodedResponse['display_name'],
      suburb: decodedResponse['address']['suburb'],
      city: decodedResponse['address']['city'] ??
          decodedResponse['address']['town'] ??
          decodedResponse['address']['village'],
      state: decodedResponse['address']['state'],
      country: decodedResponse['address']['country'],
      country_code: decodedResponse['address']['country_code'],
      postcode: decodedResponse['address']['postcode'],
    );

    setState(() {
      searchingLocation = false;
    });
  }

  @override
  void initState() {
    _mapController = MapController();
    findCurrentPosition();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _mapController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    OutlineInputBorder inputBorder = OutlineInputBorder(
      borderSide: BorderSide(
          color: widget.primaryColor ?? Theme.of(context).primaryColor),
    );
    OutlineInputBorder inputFocusBorder = OutlineInputBorder(
      borderSide: BorderSide(
          color: widget.primaryColor ?? Theme.of(context).primaryColor,
          width: 2.0),
    );
    final showZoom = widget.showZoomButtons ?? false;
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            top: 0,
            child: FlutterMap(
              options: MapOptions(
                  initialCenter:
                      LatLng(widget.center.latitude, widget.center.longitude),
                  initialZoom: 15.0,
                  maxZoom: 18,
                  minZoom: 6,
                  onMapReady: () {
                    _mapController.mapEventStream.listen((event) async {
                      if (event is MapEvent) {
                        setState(() {});
                      }
                      if (event is MapEventMoveEnd) {
                        var client = Dio();
                        String url =
                            'https://nominatim.openstreetmap.org/reverse?format=json&lat=${event.camera.center.latitude}&lon=${event.camera.center.longitude}&zoom=18&addressdetails=1';
                        setState(() {
                          searchingLocation = true;
                        });

                        var response = await client.get(url);

                        if (kDebugMode) {
                          print("_mapController.mapEventStream");
                          print(response.data);
                        }
                        var decodedResponse =
                            response.data as Map<dynamic, dynamic>;

                        _selectedLocation = OSMdata(
                          lat: event.camera.center.latitude,
                          lon: event.camera.center.longitude,
                          displayname: decodedResponse['display_name'],
                          suburb: decodedResponse['address']['suburb'],
                          city: decodedResponse['address']['city'] ??
                              decodedResponse['address']['town'] ??
                              decodedResponse['address']['village'],
                          state: decodedResponse['address']['state'],
                          country: decodedResponse['address']['country'],
                          country_code: decodedResponse['address']
                              ['country_code'],
                          postcode: decodedResponse['address']['postcode'],

                          //"address":{"suburb":"Deux Plateaux","city":"Cocody","state":"Abidjan","ISO3166-2-lvl4":"CI-AB","country":"Côte d’Ivoire","country_code":"ci"}
                        );

                        _searchController.text = _selectedLocation != null
                            ? _selectedLocation?.displayname ?? ""
                            : (widget.showCityName
                                    ? decodedResponse['address']['city'] ??
                                        decodedResponse['address']['town'] ??
                                        decodedResponse['address']['village']
                                    : decodedResponse['display_name']) ??
                                widget.labelPicker;

                        setState(() {
                          searchingLocation = false;
                        });
                      }
                    });
                  }),
              mapController: _mapController,
              children: [
                TileLayer(
                  urlTemplate:
                      "https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}{r}.png",
                  subdomains: const ['a', 'b', 'c'],
                  // attributionBuilder: (_) {
                  //   return Text("© OpenStreetMap contributors");
                  // },
                ),
              ],
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height * 0.55,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: Center(
                child: StatefulBuilder(
                  builder: (context, setState) {
                    return Text(
                      _selectedLocation != null
                          ? (widget.showCityName
                              ? _selectedLocation?.city ??
                                  widget.labelPicker ??
                                  ""
                              : _selectedLocation?.displayname ?? "")
                          : _searchController.text,
                      textAlign: TextAlign.center,
                    );
                  },
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: IgnorePointer(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.location_pin,
                        size: 50, color: Color(0xFF00636C)),
                    Container(
                        height: 8.0,
                        width: 8.0,
                        // blur
                        decoration: BoxDecoration(
                          color: primaryColor,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: primaryColor.withOpacity(0.2),
                              spreadRadius: 2,
                              blurRadius: 3,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ))
                  ],
                ),
              ),
            ),
          ),
          if (showZoom)
            Positioned(
              bottom: 120,
              right: 5,
              child: FloatingActionButton(
                backgroundColor: Theme.of(context).primaryColor,
                onPressed: () {
                  _mapController.move(
                      _mapController.camera.center, _mapController.camera.zoom + 1);
                },
                child: const Icon(Icons.add),
              ),
            ),
          if (showZoom)
            Positioned(
              bottom: 60,
              right: 5,
              child: FloatingActionButton(
                backgroundColor: Theme.of(context).primaryColor,
                onPressed: () {
                  _mapController.move(
                      _mapController.camera.center, _mapController.camera.zoom - 1);
                },
                child: const Icon(Icons.remove),
              ),
            ),
          Positioned(
            top: 64,
            left: 0,
            right: 0,
            child: Container(
              margin: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  TextFormField(
                      cursorColor: Colors.black38,
                      controller: _searchController,
                      focusNode: _focusNode,
                      decoration: InputDecoration(
                        hintText: widget.labelPicker ?? 'Recherche',
                        border: inputBorder,
                        focusedBorder: inputFocusBorder,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 0),
                        suffixIcon: IconButton(
                          icon: searchingLocation
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(
                                  Icons.clear_outlined,
                                  color: Colors.grey,
                                ),
                          onPressed: _searchController.value != null &&
                                  _searchController.value.toString().isNotEmpty
                              ? () {
                                  _searchController.text = "";
                                  setState(() {});
                                }
                              : null,
                        ),
                      ),
                      onChanged: (String value) {
                        _debounce?.cancel();

                        _debounce =
                            Timer(const Duration(milliseconds: 600), () async {
                          if (kDebugMode) {
                            print(value);
                          }
                          var client = Dio();
                          try {
                            String url =
                                'https://nominatim.openstreetmap.org/search?q=${Uri.encodeQueryComponent(value)}&format=json&countrycodes=fr&addressdetails=1';
                            if (kDebugMode) {
                              print(url);
                            }
                            setState(() {
                              searchingLocation = true;
                            });

                            var response = await client.get(url);
                            var decodedResponse =
                                response.data as List<dynamic>;
                            if (kDebugMode) {
                              print(decodedResponse);
                            }

                            _options = decodedResponse
                                .map(
                                  (e) => OSMdata(
                                    lat: double.parse(e['lat']),
                                    lon: double.parse(e['lon']),
                                    displayname: e['display_name'],
                                    suburb: e['address']['suburb'],
                                    city: e['address']['city'] ??
                                        e['address']['town'] ??
                                        e['address']['village'],
                                    state: e['address']['state'],
                                    country: e['address']['country'],
                                    country_code: e['address']['country_code'],
                                    postcode: e['address']['postcode'],

                                    //"address":{"suburb":"Deux Plateaux","city":"Cocody","state":"Abidjan","ISO3166-2-lvl4":"CI-AB","country":"Côte d’Ivoire","country_code":"ci"}
                                  ),
                                )
                                .toList();

                            setState(() {});
                          } finally {
                            searchingLocation = false;
                            client.close();
                          }

                          setState(() {});
                        });
                      }),
                  Visibility(
                    visible: _options.length > 0,
                    child: StatefulBuilder(
                      builder: ((context, setState) {
                        return ListView.builder(
                          shrinkWrap: true,
                          padding: const EdgeInsets.all(0),
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: _options.length > 5 ? 5 : _options.length,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                ListTile(
                                  title: Text(_options[index].displayname),
                                  subtitle: Text(
                                      '${_options[index].lat},${_options[index].lon}'),
                                  onTap: () {
                                    if (kDebugMode) {
                                      print("index $index");
                                      print(_options);
                                    }
                                    _mapController.move(
                                        LatLng(_options[index].lat,
                                            _options[index].lon),
                                        15.0);

                                    _focusNode.unfocus();
                                    _selectedLocation = _options[index];
                                    _searchController.text =
                                        (widget.showCityName
                                            ? _options[index].city ??
                                                _options[index].displayname
                                            : _options[index].displayname);
                                    _options = [];
                                    setState(() {});
                                  },
                                ),
                                Divider(
                                  height: _options.length > 5
                                      ? (index == 4 ? 0 : null)
                                      : index == _options.length - 1
                                          ? 0
                                          : null,
                                )
                              ],
                            );
                          },
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 80,
            right: 10,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: IconButton(
                  onPressed: searchingLocation
                      ? null
                      : () {
                          findCurrentPosition();
                        },
                  icon: searchingLocation
                      ? const SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.location_searching),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 15,
            left: 0,
            right: 0,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: GestureDetector(
                  onTap: () {
                    _loading = true;
                    pickData().then((PickedData value) {
                      _loading = false;
                      Navigator.of(context).pop({
                        "label": value.city,
                        "value": value.city,
                        "postcode": value.postcode,
                        'locationInfo': value.toMap(),
                      });
                    });
                  },
                  child: Container(
                    width: size.width,
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(
                      color: Color(0xFFF67952),
                      borderRadius: BorderRadius.all(
                        Radius.circular(
                          12,
                        ),
                      ),
                    ),
                    child: const Text(
                      "Sélectionner",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<PickedData> pickData() async {
    print("pickData");
    LatLong center = LatLong(
        _mapController.camera.center.latitude, _mapController.camera.center.longitude);
    var client = Dio();
    String url =
        'https://nominatim.openstreetmap.org/reverse?format=json&lat=${_mapController.camera.center.latitude}&lon=${_mapController.camera.center.longitude}&zoom=18&addressdetails=1';

    if (kDebugMode) {
      print(url);
    }
    setState(() {
      searchingLocation = true;
    });
    var response = await client.get(url);
    var decodedResponse = response.data as Map<dynamic, dynamic>;
    if (kDebugMode) {
      print(decodedResponse);
    }
    String displayName = decodedResponse['display_name'];

    String city = decodedResponse['address']['city'] ??
        decodedResponse['address']['town'] ??
        (decodedResponse['address']['village'] ?? "");
    String state = decodedResponse['address']['state'];
    String country = decodedResponse['address']['country'];
    String countryCode = decodedResponse['address']['country_code'];
    String postcode = decodedResponse['address']['postcode'] ?? "";

    setState(() {
      searchingLocation = false;
    });
    return PickedData(
      latLong: center,
      address: displayName,
      postcode: postcode,
      city: city,
      state: state,
      country: country,
      country_code: countryCode,
    );
  }

  Future<void> findCurrentPosition() async {
    print("AddressChoiceScreen::findCurrentPosition");
    Location location = Location();

    bool _serviceEnabled;
    PermissionStatus _permissionGranted;
    LocationData _locationData;

    _serviceEnabled = await location.serviceEnabled();
    if (!_serviceEnabled) {
      _serviceEnabled = await location.requestService();
      if (!_serviceEnabled) {
        print("Service not enabled");
        return;
      }
    }

    _permissionGranted = await location.hasPermission();
    if (_permissionGranted == PermissionStatus.denied) {
      _permissionGranted = await location.requestPermission();
      if (_permissionGranted != PermissionStatus.granted) {
        print("Permission denied");
        return;
      }
    }

    _locationData = await location.getLocation();
    setNameCurrentPosAtInit(_locationData);
  }
}
