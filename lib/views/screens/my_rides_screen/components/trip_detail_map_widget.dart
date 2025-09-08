import 'package:driver/controllers/my_ride_controller.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/map_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class TripDetailMapWidget extends StatefulWidget {
  const TripDetailMapWidget({super.key, required this.myRideController});
  final MyRideController myRideController;

  @override
  State<TripDetailMapWidget> createState() => _TripDetailMapWidgetState();
}

class _TripDetailMapWidgetState extends State<TripDetailMapWidget> {
  BitmapDescriptor pickUpRedDotMarker = BitmapDescriptor.defaultMarker;
  BitmapDescriptor dropoffGreenDot = BitmapDescriptor.defaultMarker;

  @override
  void initState() {
    // widget.myRideController.getMapStyle();
    // ridesController.setInitialData();
    super.initState();
    createCustomMarker();
    widget.myRideController.getpolylinePoints().then((v) {
      fitPolylineInView(widget.myRideController.polylineCoordinates);
      // widget.myRideController.mapController?.animateCamera(
      //   CameraUpdate.newLatLng(gm.LatLng(
      //       widget.myRideController.selectedOrder.destinationLocationLAtLng
      //               ?.latitude ??
      //           0,
      //       widget.myRideController.selectedOrder.destinationLocationLAtLng
      //               ?.longitude ??
      //           0)),
      // );
    });
  }

  void createCustomMarker() {
    BitmapDescriptor.asset(ImageConfiguration(), Images.iconRedDot).then((v) {
      pickUpRedDotMarker = v;
      setState(() {});
    });
    BitmapDescriptor.asset(ImageConfiguration(), Images.iconGreenDot).then((v) {
      dropoffGreenDot = v;
      setState(() {});
    });
  }

  void fitPolylineInView(List<LatLng> polylinePoints) async {
    if (polylinePoints.isEmpty) return;

    // Calculate the bounds of the polyline
    LatLngBounds bounds = getLatLngBounds(polylinePoints);

    // Determine the center of the bounds
    // LatLng center = LatLng(
    //   (bounds.southwest.latitude + bounds.northeast.latitude) / 2,
    //   (bounds.southwest.longitude + bounds.northeast.longitude) / 2,
    // );

    // Fit bounds with padding
    const double horizontalPadding = 50; // Padding for left/right
    // const double verticalPadding = 500; // Padding to account for restricted height

    // Apply initial bounds fit
    await widget.myRideController.mapController?.animateCamera(
      CameraUpdate.newLatLngBounds(
        bounds,
        horizontalPadding, // Apply horizontal padding
      ),
    );

    // Scroll the map to simulate additional bottom padding for restricted height
    // const double pixelShift = 200.0; // Scroll down by 200 pixels
    // await widget.myRideController.mapController?.animateCamera(
    //   CameraUpdate.scrollBy(0, pixelShift),
    // );
  }

  LatLngBounds getLatLngBounds(List<LatLng> points) {
    double? minLat, minLng, maxLat, maxLng;

    for (var point in points) {
      if (minLat == null || point.latitude < minLat) minLat = point.latitude;
      if (minLng == null || point.longitude < minLng) minLng = point.longitude;
      if (maxLat == null || point.latitude > maxLat) maxLat = point.latitude;
      if (maxLng == null || point.longitude > maxLng) maxLng = point.longitude;
    }

    return LatLngBounds(
      southwest: LatLng(minLat!, minLng!),
      northeast: LatLng(maxLat!, maxLng!),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MyRideController>(
      assignId: true,
      id: 'map-trip-detail',
      builder: (_) {
        return Stack(
          children: [
            GoogleMap(
              mapType: MapType.normal,
              style: Constants.mapStyle,
              liteModeEnabled: false,
              rotateGesturesEnabled: true,
              scrollGesturesEnabled: true,
              zoomGesturesEnabled: true,
              zoomControlsEnabled: false,
              initialCameraPosition: CameraPosition(
                target: LatLng(
                  widget.myRideController.selectedOrder.sourceLocationLAtLng
                          ?.latitude ??
                      0,
                  widget.myRideController.selectedOrder.sourceLocationLAtLng
                          ?.longitude ??
                      0,
                ),
                zoom: 11,
              ),
              onMapCreated: (controller) {
                widget.myRideController.mapController =
                    controller; // Save the controller
                Future.delayed(
                    Duration(
                        milliseconds: widget.myRideController.mapLoadinSec),
                    () => widget.myRideController.setMapLoaded(true));
              },
              markers: {
                Marker(
                  markerId: MarkerId('sourceMarker'),
                  position: LatLng(
                    widget.myRideController.selectedOrder.sourceLocationLAtLng
                            ?.latitude ??
                        0,
                    widget.myRideController.selectedOrder.sourceLocationLAtLng
                            ?.longitude ??
                        0,
                  ),
                  icon: pickUpRedDotMarker,
                ),
                Marker(
                  markerId: MarkerId('destinationMarker'),
                  position: LatLng(
                    widget.myRideController.selectedOrder
                            .destinationLocationLAtLng?.latitude ??
                        0,
                    widget.myRideController.selectedOrder
                            .destinationLocationLAtLng?.longitude ??
                        0,
                  ),
                  icon: dropoffGreenDot,
                ),
              },
              polylines: {
                Polyline(
                  polylineId: PolylineId('route'),
                  color: AppColors.isDarkMode()
                      ? AppColors.greenPrimary
                      : AppColors.black,
                  visible: true,
                  points: widget.myRideController.polylineCoordinates,
                  width: 2,
                ),
              }, // Add polylines
              myLocationButtonEnabled: false,
              minMaxZoomPreference: const MinMaxZoomPreference(0, 20),
            ),
            if (!widget.myRideController.isMapLoaded) MapShimmer()
          ],
        );
      },
    );
  }
}
