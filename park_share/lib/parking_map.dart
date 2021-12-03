import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/plugin_api.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:material_floating_search_bar/material_floating_search_bar.dart';
import 'package:park_share/parking_location.dart';
import 'package:park_share/provider_helper.dart';
import 'package:provider/src/provider.dart';
import 'GridView.dart';

class ParkingMapPage extends StatefulWidget {
  @override
  State<ParkingMapPage> createState() => _ParkingMapPageState();
}

class _ParkingMapPageState extends State<ParkingMapPage> {
  LatLng center = LatLng(43.9452, -78.8951);
  List<ParkingLocation> parkingLocations = [];
  List<ParkingLocation> parkingSuggestions =
      ParkingLocation.generatePredefinedParkingLocations();
  FloatingSearchBarController _barController = FloatingSearchBarController();
  MapController _mapController = MapController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Center(
          child: Text("PARK IT",
              style: TextStyle(
                color: Colors.black,
              )),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.menu,
              color: Colors.black,
            ),
          )
        ],
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          makeMap(),
          buildFloatingSearchBar(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          Position position = await _getMyLocation();
          List<Placemark> placemark =
              await _getPlacemark(position.latitude, position.longitude);
          setState(
            () {
              parkingLocations.add(
                ParkingLocation(
                  placemark.first.name!,
                  "${placemark.first.street}, ${placemark.first.locality}, ${placemark.first.postalCode}, ${placemark.first.country}",
                  LatLng(position.latitude, position.longitude),
                  "",
                ),
              );
              print(parkingLocations.last.toString());
              print(parkingLocations.length);
              _mapController.move(parkingLocations.last.latLng, 16);
            },
          );
        },
        backgroundColor: Colors.white,
        child: Icon(
          Icons.gps_fixed_outlined,
          color: Colors.black,
        ),
      ),
      bottomNavigationBar: MyBottomNavigationBar(),
    );
  }

  Widget buildFloatingSearchBar() {
    //final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;
    return FloatingSearchBar(
      transitionDuration: Duration(milliseconds: 500),
      debounceDelay: Duration(milliseconds: 500),
      transitionCurve: Curves.bounceIn,
      transition: CircularFloatingSearchBarTransition(),
      controller: _barController,
      hint: 'Search for Parking',
      scrollPadding: EdgeInsets.only(top: 10, bottom: 30),
      physics: BouncingScrollPhysics(),
      //axisAlignment: isPortrait ? 0.0 : -1.0,
      openAxisAlignment: 0.0,
      //width: isPortrait ? 600 : 500,
      onQueryChanged: (query) {
        // Call your model, bloc, controller here.
      },
      onSubmitted: (query) {
        print(query);
      },
      actions: [
        FloatingSearchBarAction(
          showIfOpened: false,
          child: CircularButton(
            icon: const Icon(Icons.place),
            onPressed: () {},
          ),
        ),
        FloatingSearchBarAction.searchToClear(
          showIfClosed: false,
        ),
      ],
      builder: (context, transition) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Material(
              color: Colors.white,
              elevation: 4.0,
              child: ListView.separated(
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    return ListTile(
                      minLeadingWidth: 10,
                      leading: Icon(Icons.location_pin),
                      title: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(parkingSuggestions[index].name),
                      ),
                      onTap: () {
                        _barController.close();
                        context
                                .read<ProviderHelper>()
                                .setCurrentParkingLocation =
                            parkingSuggestions[index];
                        _mapController.move(
                            parkingSuggestions[index].latLng, 18);
                      },
                    );
                  },
                  separatorBuilder: (BuildContext context, int index) =>
                      Divider(
                        thickness: 2.0,
                      ),
                  itemCount: parkingSuggestions.length)),
        );
      },
    );
  }

  Widget makeMap() {
    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
        onTap: (tapPosition, point) {},
        center: center,
        maxZoom: 26.0,
        zoom: 16.0,
        minZoom: 12.0,
      ),
      layers: [
        TileLayerOptions(
          urlTemplate:
              "https://api.mapbox.com/styles/v1/matalex/ckwivo04r05uw14uq5qzx5jmo/tiles/256/{z}/{x}/{y}@2x?access_token=pk.eyJ1IjoibWF0YWxleCIsImEiOiJja3dpdmVyM2YwMGpnMnVvOHRidWN1czMzIn0.KFhN9dHU__nS1R0xYbS4qg",
          additionalOptions: {
            "accessToken":
                "pk.eyJ1IjoibWF0YWxleCIsImEiOiJja3dpdmVyM2YwMGpnMnVvOHRidWN1czMzIn0.KFhN9dHU__nS1R0xYbS4qg",
            "id": "mapbox.mapbox-streets-v8"
          },
        ),
        MarkerLayerOptions(markers: [
          Marker(
            point: context
                .watch<ProviderHelper>()
                .getCurrentParkingLocation
                .latLng,
            builder: (context) {
              return IconButton(
                  onPressed: () {
                    showModalBottomSheet(
                      constraints: BoxConstraints.expand(height: 220),
                      context: context,
                      builder: (context) {
                        return bottomSheet();
                      },
                    );
                  },
                  icon: Icon(
                    Icons.location_pin,
                    color: Colors.red,
                    size: 25,
                  ));
            },
          )
        ]),
      ],
    );
  }

  Future<Position> _getMyLocation() async {
    LocationPermission permission;
    permission = await Geolocator.checkPermission();

    Geolocator.requestPermission();

    return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.best);
  }

  Future<List<Placemark>> _getPlacemark(
      double latitude, double longitude) async {
    return await placemarkFromCoordinates(latitude, longitude);
  }

  Widget bottomSheet() {
    return BottomSheet(
      builder: (context) {
        return Column(
          children: [
            SizedBox(
              height: 20,
            ),
            Row(
              children: [
                SizedBox(
                  width: 20,
                ),
                Container(
                  height: 100,
                  width: 100,
                  child: Image.asset(
                    context
                        .watch<ProviderHelper>()
                        .getCurrentParkingLocation
                        .parkingImage,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context
                            .watch<ProviderHelper>()
                            .getCurrentParkingLocation
                            .name,
                        style: TextStyle(
                          shadows: <Shadow>[
                            Shadow(
                              offset: Offset(.7, .7),
                              blurRadius: 3.0,
                              color: Color.fromARGB(255, 0, 0, 0),
                            ),
                          ],
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "ID = 1021454505408",
                        style: TextStyle(
                          shadows: <Shadow>[
                            Shadow(
                              offset: Offset(.7, .7),
                              blurRadius: 3.0,
                              color: Color.fromARGB(255, 0, 0, 0),
                            ),
                          ],
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Availability: 10AM to 3AM",
                        style: TextStyle(
                          shadows: <Shadow>[
                            Shadow(
                              offset: Offset(.7, .7),
                              blurRadius: 3.0,
                              color: Color.fromARGB(255, 0, 0, 0),
                            ),
                          ],
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Notes: ${context.watch<ProviderHelper>().getCurrentParkingLocation.name}, park anywhere",
                        style: TextStyle(
                          shadows: <Shadow>[
                            Shadow(
                              offset: Offset(.7, .7),
                              blurRadius: 3.0,
                              color: Color.fromARGB(255, 0, 0, 0),
                            ),
                          ],
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
            SizedBox(
              height: 10,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      style: ButtonStyle(
                        fixedSize:
                            MaterialStateProperty.all<Size>(Size(200, 60)),
                        backgroundColor:
                            MaterialStateProperty.all<Color>(Colors.grey[800]!),
                        shape:
                            MaterialStateProperty.all<RoundedRectangleBorder>(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => GridPage()),
                        );
                      },
                      child: Text(
                        "Select this Location",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 17),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    )
                  ],
                ),
              ),
            )
          ],
        );
      },
      onClosing: () {},
    );
  }
}

class MyBottomNavigationBar extends StatefulWidget {
  @override
  _MyBottomNavigationBarState createState() => _MyBottomNavigationBarState();
}

class _MyBottomNavigationBarState extends State<MyBottomNavigationBar> {
  int _currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: (value) {
        setState(() {
          _currentIndex = value;
        });
      },
      items: [
        BottomNavigationBarItem(
          icon: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Icon(
              Icons.home_outlined,
              color: Colors.black,
            ),
          ),
          label: "",
        ),
        BottomNavigationBarItem(
          icon: Icon(
            Icons.list_alt_rounded,
            color: Colors.black,
          ),
          label: "",
        ),
        BottomNavigationBarItem(
          icon: Icon(
            Icons.add_circle_outline,
            color: Colors.black,
          ),
          label: "",
        ),
        BottomNavigationBarItem(
          icon: Icon(
            Icons.person_outline_outlined,
            color: Colors.black,
          ),
          label: "",
        ),
      ],
    );
  }
}
