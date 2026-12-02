
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:quick_kick/core/resources/colors_manager.dart';
import 'package:quick_kick/core/resources/font_manager.dart';
import 'package:quick_kick/core/resources/padding_manager.dart';
import 'package:quick_kick/core/resources/size_manager.dart';
import 'package:quick_kick/core/resources/strings_manager.dart';
import 'package:quick_kick/core/resources/vertical_manager.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Stack(
          fit: StackFit.expand,
          children: [
            FlutterMap(
              options: const MapOptions(
                initialCenter: LatLng(30.0444, 31.2357),
                initialZoom: 12,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.quick_kick',
                ),
              ],
            ),

            Positioned(
              top: VerticalManager.vertical50,
              left: PaddingManager.padding16,
              right: PaddingManager.padding16,
              child: TextField(
                style: TextStyle(
                  color: ColorsManager.blackColor,
                  fontSize: FontManager.fontSize16,
                ),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: ColorsManager.secondaryColor,
                  hintText: StringsManager.search,
                  hintStyle: TextStyle(
                    color: ColorsManager.greyColor,
                    fontSize: FontManager.fontSize16,
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: ColorsManager.greyColor,
                  ),
                  suffixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.close, color: ColorsManager.greyColor),
                    ],
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(SizeManager.size15),
                    borderSide: BorderSide(
                      color: ColorsManager.greyHalfOpacityColor,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(SizeManager.size15),
                    borderSide: BorderSide(color: ColorsManager.primaryColor),
                  ),
                  contentPadding: EdgeInsets.all(PaddingManager.padding16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
