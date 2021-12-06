import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/plugin_api.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:material_floating_search_bar/material_floating_search_bar.dart';
import 'package:park_share/Parking_map/http_helper.dart';
import 'package:park_share/Parking_map/map_builder.dart';
import 'package:park_share/Parking_map/parking_location.dart';
import 'package:park_share/Parking_map/provider_helper.dart';
import 'package:provider/src/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:park_share/Bottom_Navigation_Bar/bottom_navigation_bar.dart';

class ParkingMapPage extends StatefulWidget {
  @override
  State<ParkingMapPage> createState() => _ParkingMapPageState();
}

class _ParkingMapPageState extends State<ParkingMapPage> {
  String? _selectedParkingName;
  LatLng _center = LatLng(43.9452, -78.8951);
  List<ParkingLocation> _parkingLocations = [];
  List<ParkingLocation> _parkingSuggestions =
      ParkingLocation.generatePredefinedParkingLocations();
  List<ParkingLocation> _parkingSuggestionsFiltered = [];
  FloatingSearchBarController _barController = FloatingSearchBarController();
  MapController _mapController = MapController();
  ScrollController _controller = ScrollController();
  @override
  void initState() {
    // TODO: implement initState
    _parkingSuggestionsFiltered = _searchParking(query: "");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.teal,
        centerTitle: true,
        title: Text(
          "Maps",
          style: GoogleFonts.playfairDisplay(
            fontStyle: FontStyle.normal,
            fontWeight: FontWeight.bold,
            fontSize: 35,
            color: Colors.white,
          ),
        ),
      ),
      body: context.watch<HttpHelper>().getPoly
          ? MapBuilder()
          : Stack(
              children: [
                MapBuilder(),
                buildFloatingSearchBar(),
              ],
            ),
      bottomNavigationBar: MyBottomNavigationBar(0),
    );
  }

  Widget buildFloatingSearchBar() {
    return FloatingSearchBar(
      transitionDuration: Duration(milliseconds: 500),
      debounceDelay: Duration(milliseconds: 500),
      transitionCurve: Curves.bounceIn,
      transition: CircularFloatingSearchBarTransition(),
      controller: _barController,
      hint: 'Search for Parking',
      scrollPadding: EdgeInsets.only(top: 10, bottom: 30),
      physics: BouncingScrollPhysics(),
      openAxisAlignment: 0.0,
      title: Text(
          context.watch<ProviderHelper>().getTitle ?? 'Enter Parking Name'),
      onQueryChanged: (query) {
        setState(() {
          _parkingSuggestionsFiltered = _searchParking(query: query);
        });
      },
      onSubmitted: (query) {
        if (_parkingSuggestionsFiltered.contains(query)) {}
      },
      actions: [
        FloatingSearchBarAction(
          showIfOpened: false,
          child: CircularButton(
            icon: Icon(Icons.place),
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
          child: Wrap(
            children: [
              Container(
                constraints: BoxConstraints.loose(Size.fromHeight(225)),
                decoration: BoxDecoration(
                  color: Colors.teal.withOpacity(0.5),
                  backgroundBlendMode: BlendMode.darken,
                ),
                child: ListView.separated(
                    controller: _controller,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return ListTile(
                        minLeadingWidth: 10,
                        leading: Icon(
                          Icons.location_pin,
                          color: Colors.white,
                        ),
                        title: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            _parkingSuggestionsFiltered[index].name,
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        ),
                        onTap: () {
                          _barController.close();
                          context
                                  .read<ProviderHelper>()
                                  .setCurrentParkingLocation =
                              _parkingSuggestionsFiltered[index];
                          context.read<ProviderHelper>().setTiltle =
                              _parkingSuggestions[index].name;
                          _mapController.move(
                              _parkingSuggestionsFiltered[index].latLng, 18);
                          _selectedParkingName =
                              _parkingSuggestionsFiltered[index].name;
                        },
                      );
                    },
                    separatorBuilder: (BuildContext context, int index) =>
                        Divider(
                          thickness: 2.0,
                        ),
                    itemCount: _parkingSuggestionsFiltered.length),
              )
            ],
          ),
        );
      },
    );
  }

  Future<List<Placemark>> _getPlacemark(
      double latitude, double longitude) async {
    return await placemarkFromCoordinates(latitude, longitude);
  }

  List<ParkingLocation> _searchParking({required String query}) {
    if ((query.isEmpty != true) && (query != "")) {
      return _parkingSuggestions
          .where((element) =>
              element.name.contains(RegExp(query, caseSensitive: false)))
          .toList();
    } else {
      return _parkingSuggestions;
    }
  }
}
