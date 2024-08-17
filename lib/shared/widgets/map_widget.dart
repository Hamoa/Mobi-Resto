import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../main.dart';
import '../theme/app_colors.dart';

class MapSample extends StatefulWidget {
  const MapSample({Key? key}) : super(key: key);

  @override
  State<MapSample> createState() => MapSampleState();
}

class MapSampleState extends State<MapSample> {
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  static const CameraPosition _kGooglePlex = CameraPosition(
    target: LatLng(4.051410, 9.768375),
    zoom: 10.4746,
  );

  Polyline? _polyline;
  LatLng? _currentLocation;

  final Map<String, Marker> _markers = {};

  List<Map<String, dynamic>?>? _restaurants = []; // Liste des restaurants

  @override
  void initState() {
    super.initState();
    getCurrentLocation().then((position) {
      setState(() {
        _currentLocation = LatLng(position.latitude, position.longitude);
      });
      print('Latitude: ${position.latitude}, Longitude: ${position.longitude}');
    }).catchError((error) {
      print('Erreur lors de la récupération de la position actuelle: $error');
    });
    // Appel de la fonction pour récupérer les restaurants
    getAllRestaurants();
  }

  Future<Position> getCurrentLocation() async {
    await Geolocator.checkPermission();
    await Geolocator.requestPermission();

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    return position;
  }

  Future<void> getAllRestaurants() async {
    try {
      final response = await supabase.from('restaurants').select('*');

      if (response == null) {
        print("Error: No menu found for restaurants");
      }

      List<Map<String, dynamic>?>? menus = [];
      for (var menu in response) {
        menus.add({
          "id": menu['id'],
          "restaurant_name": menu['restaurant_name'],
          "lat": double.parse(menu['lat'].toString()),
          "long": double.parse(menu['long'].toString())
        } as Map<String, dynamic>?);
      }

      setState(() {
        _restaurants = menus;
      });
      _generatedMarkers();
      print(_restaurants);
      print(" Ob 6");
    } catch (e) {
      print('$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.location_on_outlined, color: Colors.black26),
        title: Text(
          'Localisation',
          style: TextStyle(color: Colors.black26),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Material(
              borderRadius: BorderRadius.circular(10),
              color: const Color.fromARGB(255, 152, 222, 255),
              child: InkWell(
                child: Padding(
                  padding: EdgeInsets.all(8),
                  child: Icon(
                    Icons.restaurant,
                    color: Colors.white,
                  ),
                ),
                onTap: () {
                  showBottomSheet(context);
                },
              ),
            ),
          ),
        ],
      ),
      body: GoogleMap(
        mapType: MapType.normal,
        initialCameraPosition: _kGooglePlex,
        onMapCreated: (GoogleMapController controller) {
          _controller.complete(controller);
        },
        markers: _markers.values.toSet(),
        polylines: _polyline != null ? {_polyline!} : {},
      ),
    );
  }

  _generatedMarkers() async {
    for (int i = 0; i < _restaurants!.length; i++) {
      BitmapDescriptor customMarker = await BitmapDescriptor.fromAssetImage(
        ImageConfiguration(devicePixelRatio: 2, size: Size(30, 20)),
        'assets/images/marker.png',
      );
      _markers[i.toString()] = Marker(
        markerId: MarkerId(i.toString()),
        position: LatLng(
          double.parse(_restaurants![i]!['lat'].toString()),
          double.parse(_restaurants![i]!['long'].toString()),
        ),
        icon: customMarker,
        infoWindow: InfoWindow(
          title: _restaurants![i]!['restaurant_name'],
          // snippet: restaurant['address'],
        ),
      );
    }
  }

  // Widget _buildContainer() {
  //   return Align(
  //     alignment: Alignment.bottomLeft,
  //     child: Container(
  //       margin: EdgeInsets.symmetric(vertical: 20.0),
  //       height: 150.0,
  //       child: ListView(
  //         scrollDirection: Axis.horizontal,
  //         children: <Widget>[
  //           SizedBox(width: 10.0),
  //           for (int i = 0; i < _restaurants!.length; i++)
  //             GestureDetector(
  //               onTap: () {
  //                 _showRouteToRestaurant(
  //                   LatLng(
  //                     double.parse(_restaurants![i]!['lat'].toString()),
  //                     double.parse(_restaurants![i]!['long'].toString()),
  //                   ),
  //                 );
  //               },
  //               child: Padding(
  //                 padding: const EdgeInsets.all(8.0),
  //                 child: _boxes(
  //                     "assets/images/restaurant.jpg",
  //                     double.parse(_restaurants![i]!['lat'].toString()),
  //                     -double.parse(_restaurants![i]!['long'].toString()),
  //                     _restaurants![i]!['restaurant_name']),
  //               ),
  //             ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget _boxes(String _image, double lat, double long, String restaurantName) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        child: new FittedBox(
          child: Material(
              color: Colors.white,
              elevation: 14.0,
              borderRadius: BorderRadius.circular(24.0),
              shadowColor: Color(0x802196F3),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Container(
                    margin: EdgeInsets.all(8.0),
                    width: 180,
                    height: 190,
                    child: ClipRRect(
                      borderRadius: new BorderRadius.circular(24.0),
                      child: Image(
                        fit: BoxFit.fill,
                        image: AssetImage("assets/images/restaurant.jpg"),
                      ),
                    ),
                  ),
                  Container(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: myDetailsContainer1(restaurantName),
                    ),
                  ),
                ],
              )),
        ),
      ),
    );
  }

  Widget myDetailsContainer1(String restaurantName) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Container(
              child: Text(
            restaurantName,
            style: TextStyle(
                color: AppColors.primary,
                fontSize: 24.0,
                fontWeight: FontWeight.bold),
          )),
        ),
        SizedBox(height: 5.0),
        Container(
            child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: <Widget>[
            Container(
                child: Text(
              "4.1",
              style: TextStyle(
                color: Colors.black54,
                fontSize: 18.0,
              ),
            )),
            Container(
              child: Icon(
                Icons.star,
                color: Colors.amber,
                size: 15.0,
              ),
            ),
            Container(
              child: Icon(
                Icons.star,
                color: Colors.amber,
                size: 15.0,
              ),
            ),
            Container(
              child: Icon(
                Icons.star,
                color: Colors.amber,
                size: 15.0,
              ),
            ),
            Container(
              child: Icon(
                Icons.star,
                color: Colors.amber,
                size: 15.0,
              ),
            ),
            Container(
              child: Icon(
                Icons.star,
                color: Colors.amber,
                size: 15.0,
              ),
            ),
            Container(
                child: Text(
              "(946)",
              style: TextStyle(
                color: Colors.black54,
                fontSize: 18.0,
              ),
            )),
          ],
        )),
        SizedBox(height: 5.0),
        Container(
            child: Text(
          "Cameroun \u00B7 \u0024\u0024 \u00B7 1.6 mi",
          style: TextStyle(
            color: Colors.black54,
            fontSize: 18.0,
          ),
        )),
        SizedBox(height: 5.0),
        Container(
            child: Text(
          "Closed \u00B7 Opens 17:00 Thu",
          style: TextStyle(
              color: Colors.black54,
              fontSize: 18.0,
              fontWeight: FontWeight.bold),
        )),
      ],
    );
  }

  _drawPolylineToRestaurant(double lat, double long) async {
    final GoogleMapController controller = await _controller.future;
    controller.animateCamera(CameraUpdate.newCameraPosition(
      CameraPosition(
        target: LatLng(lat, long),
        zoom: 14.0,
      ),
    ));

    setState(() {
      _polyline = Polyline(
        polylineId: PolylineId('polyline'),
        color: Colors.red,
        points: [
          _currentLocation!,
          LatLng(lat, long),
        ],
      );
    });
  }

  void showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      scrollControlDisabledMaxHeightRatio: 0.6,
      context: context,
      builder: (BuildContext context) {
        return Container(
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: [
              Container(
                alignment: Alignment.center,
                margin: const EdgeInsets.only(top: 10),
                padding: const EdgeInsets.all(4.0),
                width: 120,
                decoration: BoxDecoration(
                    color: AppColors.secondary,
                    borderRadius: BorderRadius.circular(20)),
              ),
              const SizedBox(
                height: 14,
              ),
              Text(
                'Liste des restaurants',
                style: TextStyle(fontSize: 16),
              ),
              Expanded(
                child: SizedBox(
                  height: 500,
                  child: CustomScrollView(
                    slivers: [
                      SliverGrid(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 5,
                          crossAxisSpacing: 5,
                        ),
                        delegate: SliverChildBuilderDelegate(
                          (BuildContext context, int index) {
                            final restaurantName =
                                _restaurants![index]!['restaurant_name']
                                    .toString();
                            final firstWord =
                                restaurantName.split(' ')[0].toUpperCase();
                            return GestureDetector(
                              onTap: () {
                                _drawPolylineToRestaurant(
                                    _restaurants![index]!['lat'],
                                    _restaurants![index]!['long']);
                              },
                              child: _boxes(
                                "assets/images/restaurant.jpg",
                                double.parse(
                                    _restaurants![index]!['lat'].toString()),
                                -double.parse(
                                    _restaurants![index]!['long'].toString()),
                                _restaurants![index]!['restaurant_name'],
                              ),
                            );
                          },
                          childCount: _restaurants!.length,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
