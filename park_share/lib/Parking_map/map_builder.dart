import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/plugin_api.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:material_floating_search_bar/material_floating_search_bar.dart';
import 'package:park_share/Parking_map/bottom_sheet_maps.dart';
import 'package:park_share/Parking_map/parking_location.dart';
import 'package:park_share/Parking_map/provider_helper.dart';
import 'package:provider/src/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:park_share/Bottom_Navigation_Bar/bottom_navigation_bar.dart';
import 'http_helper.dart';
import 'package:park_share/Parking_map/route.dart' as r;

class MapBuilder extends StatefulWidget {
  @override
  _MapBuilderState createState() => _MapBuilderState();
}

class _MapBuilderState extends State<MapBuilder> {
  r.Route? route;
  LatLng _center = LatLng(43.9452, -78.8951);
  List<ParkingLocation> _parkingSuggestions =
      ParkingLocation.generatePredefinedParkingLocations();
  MapController _mapController = MapController();
  ScrollController scrollController = ScrollController();
  @override
  Widget build(BuildContext context) {
    HttpHelper httpHelper = context.watch<HttpHelper>();
    if (httpHelper.getPoly) {
      return Stack(
        fit: StackFit.expand,
        children: [
          FutureBuilder(
            future: HttpHelper.getRoute(
                context.watch<HttpHelper>().getSource!.latitude,
                context.watch<HttpHelper>().getSource!.longitude,
                context.watch<HttpHelper>().getDestination!.latitude,
                context.watch<HttpHelper>().getDestination!.longitude),
            builder: (BuildContext context, AsyncSnapshot snapshot) {
              // context.read<ProviderHelper>().setRoute = snapshot.data;
              // r.Route route = context.watch<ProviderHelper>().getRoute;
              //print(snapshot.data);
              route = snapshot.data;
              print("PPPPPPP");
              print(route);
              print("PPPPPPP");
              if (!snapshot.hasData) {
                return Center(child: CircularProgressIndicator());
              }
              // print(snapshot.data);
              return FlutterMap(
                options: MapOptions(
                  onTap: (tapPosition, point) async {},
                  center: _center,
                  //maxZoom: 26.0,
                  zoom: 10.0,
                  //minZoom: 12.0,
                ),
                layers: [
                  TileLayerOptions(
                    urlTemplate: HttpHelper.urlTemplate,
                    additionalOptions: {
                      "accessToken": HttpHelper.acces_token,
                      "id": HttpHelper.id,
                    },
                  ),
                  MarkerLayerOptions(
                    markers: [
                      Marker(
                        point: context.watch<HttpHelper>().getSource!,
                        builder: (context) {
                          return IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.location_pin,
                              color: Colors.black,
                            ),
                          );
                        },
                      ),
                      Marker(
                        point: context.watch<HttpHelper>().getDestination!,
                        builder: (context) {
                          return IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.location_pin,
                              color: Colors.black,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  PolylineLayerOptions(polylines: [
                    Polyline(
                      strokeWidth: 4,
                      color: Colors.teal,
                      points:
                          List.generate(snapshot.data.getPath.length, (index) {
                        return LatLng(snapshot.data.getPath[index].longitude,
                            snapshot.data.getPath[index].latitude);
                      }),
                    ),
                  ])
                ],
              );
              ;
            },
          ),

          // SizedBox.expand(child: DraggableScrollableSheet(builder:
          //     (BuildContext context, ScrollController scrollController) {
          //   return Container(
          //     color: Colors.teal.withOpacity(0.5),
          //     child: ListView.builder(
          //       controller: scrollController,
          //       itemCount: route!.getInstructions!.length,
          //       itemBuilder: (BuildContext context, int index) {
          //         return ListTile(
          //             title: Text(
          //           "${index + 1}.${route!.getInstructions![index]}",
          //         ));
          //       },
          //     ),
          //   );
          // }))
          // DraggableScrollableSheet(
          //   builder: (context, scrollController) {
          //     return SingleChildScrollView(
          //       controller: scrollController,
          //       child: GestureDetector(
          //         onDoubleTap: () => scrollController,
          //         child: Container(
          //           color: Colors.teal,
          //           child: Column(
          //             crossAxisAlignment: CrossAxisAlignment.start,
          //             children: List.generate(
          //               route!.getInstructions!.length,
          //               (index) {
          //                 return Text(
          //                   "${index + 1}.${route!.getInstructions![index]}",
          //                 );
          //               },
          //             ),
          //           ),
          //         ),
          //       ),
          //     );
          //   },
          // ),
          // Container(
          //   child: Column(
          //     children: List.generate(
          //       providerHelper.getRoute!.getInstructions.length,
          //       (index) {
          //         return Text(
          //           "${index + 1}.${providerHelper.getRoute!.getInstructions[index]}",
          //         );
          //       },
          //     ),
          //   ),
          // )
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                    color: Colors.black,
                    //iconSize: 50,
                    onPressed: () {
                      context.read<HttpHelper>().setPoly = false;
                      setState(() {});
                    },
                    icon: CircleAvatar(
                      child: Icon(
                        Icons.keyboard_arrow_left,
                        color: Colors.white,
                        size: 30,
                      ),
                    )),
              ],
            ),
          )
        ],
      );
    }
    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
        onTap: (tapPosition, point) async {},
        center: _center,
        maxZoom: 26.0,
        zoom: 16.0,
        minZoom: 12.0,
      ),
      layers: [
        TileLayerOptions(
          urlTemplate: HttpHelper.urlTemplate,
          additionalOptions: {
            "accessToken": HttpHelper.acces_token,
            "id": HttpHelper.id,
          },
        ),
        MarkerLayerOptions(
          markers: List.generate(
            _parkingSuggestions.length,
            (index) {
              return Marker(
                point: _parkingSuggestions[index].latLng,
                builder: (context) {
                  return IconButton(
                      onPressed: () {
                        HttpHelper httpHelper = context.read<HttpHelper>();
                        httpHelper.setDestination =
                            _parkingSuggestions[index].latLng;
                        _mapController.move(
                            _parkingSuggestions[index].latLng, 18);
                        context
                                .read<ProviderHelper>()
                                .setCurrentParkingLocation =
                            _parkingSuggestions[index];
                        showModalBottomSheet(
                          constraints: BoxConstraints.expand(height: 220),
                          context: context,
                          builder: (context) {
                            return BottomSheetMap();
                          },
                        );
                      },
                      icon: Icon(
                        Icons.location_pin,
                        color: Colors.orange,
                        size: 25,
                      ));
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
