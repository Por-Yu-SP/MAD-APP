// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:mad_project_v1/homepage.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:geolocator/geolocator.dart';

class map extends StatefulWidget {
  const map({super.key});

  @override
  State<map> createState() => _mapState();
}



class _mapState extends State<map> {
  LatLng? userPosition;
  final List<LatLng> fixedLocations = [
  LatLng(1.4351301240729977, 103.78039359947167), // Marsiling 
  LatLng(1.4473204547442071, 103.8235857128454), // Bukit Canberra
  LatLng(1.412068107809097, 103.83128923339888), // YISHUN
  LatLng(1.382218034891583, 103.84590306658733), // YCK
  LatLng(1.3668408928028586, 103.84055606973833),//AMK
  LatLng(1.3520197130636284, 103.87220511325334),//Serangoon
  LatLng(1.3104784805072494, 103.85954380274767),//JALAN BESAR
  LatLng(1.3471460050561963, 103.7290387175901),//Jurong East
  LatLng(1.3383231148711934, 103.69410504692934),//Jurong West
  LatLng(1.3912346142105239, 103.7480868356331),//CCK
  LatLng(1.3820654603209925, 103.76465977449845),//Bukit Panjang
  LatLng(1.3537049783245694, 103.94073009267426),//Tampines
  LatLng(1.3967485557460604, 103.88690636402893),//SengKang
  LatLng(1.3740699157966498, 103.95154615100942),//Pasir ris
  LatLng(1.302138773925301, 103.88610580858378),//Tanjong Katong
  LatLng(1.310010751865757, 103.77686352493731),//SP
  LatLng(1.4073153832034138, 104.02898903329246),//TEKONG LOL
  LatLng(40.689355129067856, -74.04452186162072),//USAAAAAAAA
  LatLng(48.85826419007177, 2.2944276523368066)
  
];
  // ignore: annotate_overrides
  void initState() {
    super.initState();
    _determinePosition().then((pos) {
      setState(() {
        userPosition = LatLng(pos.latitude, pos.longitude);
      });
    }).catchError((e) {
    });
    }
  @override
  Widget build(BuildContext context) {
    



    if (userPosition == null) {
        return const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        );
      }

      return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text("Tap on a Gym", style: TextStyle(fontWeight: FontWeight.bold,color:Colors.white)),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        ),
        bottomNavigationBar: Container(
          color: const Color.fromARGB(255, 0, 0, 0),
          child: IconButton(onPressed: (){
            Navigator.push(context,MaterialPageRoute(builder: (context)=>homepage()));
          }, 
          color: Colors.white,
          icon: Icon(Icons.home)),
        ),

        
        //https://pub.dev/packages/geolocator
        //https://docs.fleaflet.dev/
        

        body: FlutterMap(
        options: MapOptions(
          initialCenter: userPosition!, // Center the map 
          initialZoom: 9.2,
        ),
        children: [
          TileLayer( // Bring your own tiles
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', // For demonstration only
            userAgentPackageName: 'com.example.mad_project_v1', // must not be empty
            tileProvider: NetworkTileProvider(), // recommended for Android
            // And many more recommended properties!
          ),
        
        
          //https://docs.fleaflet.dev/layers/marker-layer
          MarkerLayer(
            markers: [
              Marker(
                point: userPosition!,
                width: 50,
                height: 50,
                child: const Icon(Icons.my_location, size: 40, color: Colors.blue),
              ),
              ...fixedLocations.map((loc) => Marker(
                point: loc,
                width: 40,
                height: 40,
                child: GestureDetector(
                  onTap: (){
                    //https://pub.dev/packages/url_launcher
                    final url = Uri.parse(
                    'https://www.google.com/maps/dir/?api=1&destination=${loc.latitude},${loc.longitude}&travelmode=driving', //Copied this format from google maps :D
                  );
                  launchUrl(url, mode: LaunchMode.externalApplication); //launch the google maps
                  },
                  child: Icon(Icons.location_on, color: Colors.red, size: 30)),
              )),
            ],
          ),
          RichAttributionWidget( // Include a stylish prebuilt attribution widget that meets all requirments
            attributions: [
              TextSourceAttribution(
                'OpenStreetMap contributors',
                onTap: () => launchUrl(Uri.parse('https://openstreetmap.org/copyright')), // (external)
              ),
              // Also add images...
            ],
          ),
        ],
            ),
      );
  }
}



/// Determine the current position of the device.
///
/// When the location services are not enabled or permissions
/// are denied the `Future` will return an error.
Future<Position> _determinePosition() async {
  bool serviceEnabled;
  LocationPermission permission;

  // Test if location services are enabled.
  serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    // Location services are not enabled don't continue
    // accessing the position and request users of the 
    // App to enable the location services.
    return Future.error('Location services are disabled.');
  }

  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      // Permissions are denied, next time you could try
      // requesting permissions again (this is also where
      // Android's shouldShowRequestPermissionRationale 
      // returned true. According to Android guidelines
      // your App should show an explanatory UI now.
      return Future.error('Location permissions are denied');
    }
  }
  
  if (permission == LocationPermission.deniedForever) {
    // Permissions are denied forever, handle appropriately. 
    return Future.error(
      'Location permissions are permanently denied, we cannot request permissions.');
  } 

  // When we reach here, permissions are granted and we can
  // continue accessing the position of the device.
  return await Geolocator.getCurrentPosition();
}