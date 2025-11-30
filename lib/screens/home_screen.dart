import 'package:flutter/material.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:info/config/theme.dart';
import 'package:info/data/locations.dart';
import 'package:info/screens/help_section.dart';
import 'package:info/widgets/location_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  MapLibreMapController? mapController;
  static const LatLng _infocalCenter = LatLng(-17.371626, -66.141708);
  final TextEditingController _searchController = TextEditingController();

  bool _isSearching = false;
  List<CampusLocation> _searchResults = [];

  Circle? _selectedCircle;
  CampusLocation? _selectedLocation;

  @override
  void initState() {
    super.initState();
    _requestLocationPermission();
    _searchResults = infocalLocations;
  }

  Future<void> _requestLocationPermission() async {
    await Permission.location.request();
  }

  void _onMapCreated(MapLibreMapController controller) {
    mapController = controller;
  }

  void _runFilter(String enteredKeyword) {
    List<CampusLocation> results = [];
    if (enteredKeyword.isEmpty) {
      results = infocalLocations;
    } else {
      results = infocalLocations
          .where((loc) =>
          loc.name.toLowerCase().contains(enteredKeyword.toLowerCase()))
          .toList();
    }
    setState(() {
      _searchResults = results;
    });
  }

  Future<void> _goToLocation(CampusLocation location) async {
    setState(() {
      _isSearching = false;
      _searchController.clear();
      _selectedLocation = location;
      FocusScope.of(context).unfocus();
    });

    mapController?.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: location.coordinate,
          zoom: 19.5,
          tilt: 50.0,
          bearing: 0.0,
        ),
      ),
    );

    if (_selectedCircle != null) {
      await mapController?.removeCircle(_selectedCircle!);
    }
    _selectedCircle = await mapController?.addCircle(
      CircleOptions(
        geometry: location.coordinate,
        circleColor: "#e31025",
        circleRadius: 12,
        circleStrokeWidth: 3,
        circleStrokeColor: "#FFFFFF",
        circleOpacity: 1.0,
      ),
    );
  }

  void _closeCard() async {
    setState(() {
      _selectedLocation = null;
    });
    if (_selectedCircle != null) {
      await mapController?.removeCircle(_selectedCircle!);
      _selectedCircle = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final double searchHeight = MediaQuery.of(context).size.height * 0.5;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          IgnorePointer(
            ignoring: _selectedIndex == 1,
            child: MapLibreMap(
              styleString: "https://tiles.openfreemap.org/styles/liberty",
              onMapCreated: _onMapCreated,
              initialCameraPosition: const CameraPosition(
                target: _infocalCenter,
                zoom: 16.0,
                tilt: 60.0,
                bearing: 0.0,
              ),
              myLocationEnabled: true,
              myLocationRenderMode: MyLocationRenderMode.compass,
              myLocationTrackingMode: MyLocationTrackingMode.none,
              onMapClick: (point, coordinates) {
                if (_isSearching || _selectedLocation != null) {
                  setState(() {
                    _isSearching = false;
                    _selectedLocation = null;
                    FocusScope.of(context).unfocus();
                  });
                }
              },
            ),
          ),

          if (_selectedIndex == 0) ...[
            if (_isSearching)
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isSearching = false;
                    FocusScope.of(context).unfocus();
                  });
                },
                child: Container(color: Colors.black.withOpacity(0.4)),
              ),

            Positioned(
              top: 60,
              left: 20,
              right: 20,
              height: _isSearching ? searchHeight : 55,
              child: Column(
                children: [
                  Container(
                    height: 55,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: _isSearching
                          ? const BorderRadius.vertical(top: Radius.circular(30))
                          : BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _searchController,
                      style: const TextStyle(
                        color: Colors.black87,
                        fontSize: 16,
                        fontWeight: FontWeight.w500
                      ),
                      onTap: () {
                        setState(() {
                          _isSearching = true;
                          _searchResults = infocalLocations;
                          _selectedLocation = null;
                        });
                      },
                      onChanged: (value) => _runFilter(value),
                      decoration: InputDecoration(
                        hintText: "Buscar aula, laboratorio, bloque...",
                        hintStyle: TextStyle(color: Colors.grey.shade500),
                        prefixIcon: const Icon(Icons.search, color: AppColors.primaryBlue),
                        suffixIcon: _isSearching
                            ? IconButton(
                          icon: const Icon(Icons.close, color: Colors.grey),
                          onPressed: () {
                            setState(() {
                              _searchController.clear();
                              _isSearching = false;
                              FocusScope.of(context).unfocus();
                            });
                          },
                        )
                            : null,
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                    ),
                  ),

                  if (_isSearching)
                    Expanded(
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
                        ),
                        child: ListView.separated(
                          padding: EdgeInsets.zero,
                          itemCount: _searchResults.length,
                          separatorBuilder: (context, index) => const Divider(height: 1),
                          itemBuilder: (context, index) {
                            final loc = _searchResults[index];
                            return ListTile(
                              leading: CircleAvatar(
                                backgroundColor: AppColors.secondaryBlue.withOpacity(0.2),
                                child: Icon(loc.icon, color: AppColors.primaryBlue, size: 20),
                              ),
                              title: Text(loc.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                              subtitle: Text(loc.description, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12)),
                              onTap: () => _goToLocation(loc),
                            );
                          },
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],

          if (_selectedIndex == 1)
            const Positioned.fill(
              child: HelpSection(),
            ),

          Positioned(
            bottom: 40,
            left: 30,
            right: 30,
            child: Container(
              height: 70,
              decoration: BoxDecoration(
                color: AppColors.primaryBlue,
                borderRadius: BorderRadius.circular(35),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryBlue.withOpacity(0.4),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildBottomNavItem(
                    icon: Icons.map_rounded,
                    label: "Mapa",
                    isActive: _selectedIndex == 0,
                    onTap: () {
                      setState(() {
                        _selectedIndex = 0;
                      });
                    },
                  ),
                  Container(width: 1, height: 30, color: Colors.white.withOpacity(0.2)),
                  _buildBottomNavItem(
                    icon: Icons.support_agent_rounded,
                    label: "Ayuda",
                    isActive: _selectedIndex == 1,
                    onTap: () {
                      setState(() {
                        _selectedIndex = 1;
                        _isSearching = false;
                        _selectedLocation = null;
                        FocusScope.of(context).unfocus();
                      });
                    },
                  ),
                ],
              ),
            ),
          ),

          if (_selectedIndex == 0 && _selectedLocation != null)
            LocationInfoCard(
              location: _selectedLocation!,
              onClose: _closeCard,
            ),
        ],
      ),
    );
  }

  Widget _buildBottomNavItem({
    required IconData icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isActive ? Colors.white : Colors.white60, size: 28),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isActive ? Colors.white : Colors.white60,
                fontSize: 12,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}