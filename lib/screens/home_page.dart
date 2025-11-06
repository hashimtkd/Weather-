import 'package:flutter/material.dart';
import 'package:wethere_app/service/api_service.dart';

import 'package:wethere_app/service/location_service.dart';
import 'package:wethere_app/utilities/date_formatter.dart';
import 'package:wethere_app/utilities/greetings.dart';
import 'package:wethere_app/utilities/wether_list.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _citySearchController = TextEditingController();
  final _locationService = LocationService();

  @override
  void initState() {
    getUserLocation();

    super.initState();
  }

  Future<void> getUserLocation() async {
    await _locationService.getLocation().then((_) async {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(backgroundColor: Colors.blueGrey),
        body: weathereDataList.isEmpty
            ? Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                color: Colors.blueGrey,
                child: Center(child: CircularProgressIndicator()),
              )
            : Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                color: Colors.blueGrey,
                child: Stack(
                  children: [
                    Positioned(
                      top: 10,
                      left: 10,

                      child: SizedBox(
                        height: 80,
                        width: 170,

                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(
                              "assets/icons/location.png",
                              height: 20,
                              width: 20,
                            ),
                            SizedBox(width: 10),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${_locationService.place!.locality}',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  '${_locationService.place!.thoroughfare}',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  Greetings().getGreeting(),
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    Positioned(
                      top: 90,
                      right: 20,

                      child: Visibility(
                        child: SizedBox(
                          height: 40,
                          width: 280,

                          child: Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  controller: _citySearchController,
                                  decoration: InputDecoration(
                                    hint: Text('Type name of place here...'),
                                  ),
                                  onTap: () {},
                                ),
                              ),
                              IconButton(
                                onPressed: () async {
                                  final _city = _citySearchController.text
                                      .trim();
                                  if (_city.isNotEmpty) {
                                    await fetchWetherData(_city);
                                    _citySearchController.clear();
                                    setState(() {});
                                  }
                                },
                                icon: Icon(Icons.search),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment(0, -0.2),

                      child: Visibility(
                        child: SizedBox(
                          height: 325,
                          width: 290,

                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '${weathereDataList.first.main!.temp!.toStringAsFixed(0)}°C',
                                style: TextStyle(
                                  fontSize: 50,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                '${weathereDataList.first.name}',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                '${weathereDataList.first.weather!.first.description}',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                time(
                                  weathereDataList.first.dt,
                                  weathereDataList.first.timezone,
                                ),
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment(0, 0.89),
                      child: Visibility(
                        child: Container(
                          padding: EdgeInsets.all(15),

                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(color: Colors.black12, blurRadius: 2),
                            ],
                          ),
                          height: 150,
                          width: 250,

                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Image.asset(
                                    "assets/icons/temperature humidity  high.png",
                                    height: 40,
                                    width: 30,
                                  ),

                                  Column(
                                    children: [
                                      Text('Temp Max'),
                                      Text(
                                        '${weathereDataList.first.main!.tempMax!.toStringAsFixed(0)}°C',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 20),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Image.asset(
                                        "assets/icons/temperature humidity low.png",
                                        height: 40,
                                        width: 30,
                                      ),

                                      Column(
                                        children: [
                                          Text('Temp Min'),
                                          Text(
                                            '${weathereDataList.first.main!.tempMin!.toStringAsFixed(0)}°C',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(height: 20),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,

                                children: [
                                  Image.asset(
                                    "assets/icons/sun.png",
                                    height: 40,
                                    width: 30,
                                  ),
                                  Column(
                                    children: [
                                      Text('Sunrise'),
                                      Text(
                                        time(
                                          weathereDataList.first.sys!.sunrise,
                                          weathereDataList.first.timezone,
                                        ),
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 10),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Image.asset(
                                        "assets/icons/moon.png",
                                        height: 40,
                                        width: 30,
                                      ),

                                      Column(
                                        children: [
                                          Text('Sunset'),
                                          Text(
                                            time(
                                              weathereDataList
                                                  .first
                                                  .sys!
                                                  .sunset,
                                              weathereDataList.first.timezone,
                                            ),
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
