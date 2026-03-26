import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      //new
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late List<String> _tempListOfCities;
  //1
  final _scaffoldKey = GlobalKey();
  final TextEditingController textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tempListOfCities = [];
  }

  //2
  static final List<String> _listOfCities = [
    "Tokyo",
    "New York",
    "London",
    "Paris",
    "Madrid",
    "Dubai",
    "Rome",
    "Barcelona",
    "Cologne",
    "Monte Carlo",
    "Puebla",
    "Florence",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton(
              child: const Text("Show bottom sheet"),
              onPressed: () {
                _showModal(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showModal(context) {
    showModalBottomSheet(
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(15.0)),
      ),
      context: context,
      builder: (context) {
        //3
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            return DraggableScrollableSheet(
              expand: false,
              builder:
                  (BuildContext context, ScrollController scrollController) {
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: textController,
                                  decoration: InputDecoration(
                                    contentPadding: const EdgeInsets.all(8),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(
                                        15.0,
                                      ),
                                      borderSide: const BorderSide(),
                                    ),
                                    prefixIcon: const Icon(Icons.search),
                                  ),
                                  onChanged: (value) {
                                    //4
                                    setState(() {
                                      _tempListOfCities = _buildSearchList(
                                        value,
                                      );
                                    });
                                  },
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.close),
                                color: const Color(0xFF1F91E7),
                                onPressed: () {
                                  setState(() {
                                    textController.clear();
                                    _tempListOfCities.clear();
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: ListView.separated(
                            controller: scrollController,
                            //5
                            itemCount: (_tempListOfCities.isNotEmpty)
                                ? _tempListOfCities.length
                                : _listOfCities.length,
                            separatorBuilder: (context, int index) {
                              return const Divider();
                            },
                            itemBuilder: (context, index) {
                              return InkWell(
                                //6
                                child: (_tempListOfCities.isNotEmpty)
                                    ? _showBottomSheetWithSearch(
                                        index,
                                        _tempListOfCities,
                                      )
                                    : _showBottomSheetWithSearch(
                                        index,
                                        _listOfCities,
                                      ),
                                onTap: () {
                                  //7
                                  // _scaffoldKey.currentState?.showSnackBar(
                                  //   SnackBar(
                                  //     behavior: SnackBarBehavior.floating,
                                  //     content: Text(
                                  //       (_tempListOfCities.length > 0)
                                  //           ? _tempListOfCities[index]
                                  //           : _listOfCities[index],
                                  //     ),
                                  //   ),
                                  // );

                                  // Navigator.of(context).pop();
                                },
                              );
                            },
                          ),
                        ),
                      ],
                    );
                  },
            );
          },
        );
      },
    );
  }

  //8
  Widget _showBottomSheetWithSearch(int index, List listOfCities) {
    return Text(
      listOfCities[index],
      style: const TextStyle(color: Colors.black, fontSize: 16),
      textAlign: TextAlign.center,
    );
  }

  //9
  List<String> _buildSearchList(String userSearchTerm) {
    List<String> searchList = [];

    for (int i = 0; i < _listOfCities.length; i++) {
      String name = _listOfCities[i];
      if (name.toLowerCase().contains(userSearchTerm.toLowerCase())) {
        searchList.add(_listOfCities[i]);
      }
    }
    return searchList;
  }
}
