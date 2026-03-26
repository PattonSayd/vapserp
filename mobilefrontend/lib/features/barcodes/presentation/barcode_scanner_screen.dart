import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:vaps_erp/features/barcodes/presentation/components/toggle_flashlight_button.dart';
import 'package:vaps_erp/features/barcodes/presentation/components/scanned_barcode_label.dart';
import 'package:vaps_erp/features/barcodes/presentation/components/scanner_error_widget.dart';
import 'package:vaps_erp/features/shared/rounded_buttons.dart';

@RoutePage()
class BarcodeScannerScreen extends StatefulWidget {
  const BarcodeScannerScreen({super.key});

  @override
  State<BarcodeScannerScreen> createState() => _BarcodeScannerScreenState();
}

class _BarcodeScannerScreenState extends State<BarcodeScannerScreen> {
  MobileScannerController? controller;

  Size desiredCameraResolution = const Size(1920, 1080);
  DetectionSpeed detectionSpeed = DetectionSpeed.normal;
  int detectionTimeoutMs = 700;

  BoxFit boxFit = BoxFit.cover;
  bool enableLifecycle = false;
  bool _hasScanned = false;

  List<BarcodeFormat> selectedFormats = [
    BarcodeFormat.ean13,
    BarcodeFormat.ean8,
    BarcodeFormat.code128,
    BarcodeFormat.itf,
    BarcodeFormat.upcA,
    BarcodeFormat.upcE,
  ];

  MobileScannerController initController() => MobileScannerController(
    autoStart: false,
    cameraResolution: desiredCameraResolution,
    detectionTimeoutMs: detectionTimeoutMs,
    formats: selectedFormats,
  );

  @override
  void initState() {
    super.initState();
    controller = initController();
    controller!.barcodes.listen(_handleBarcodes);
    unawaited(controller!.start());
  }

  Future<void> _handleBarcodes(BarcodeCapture capture) async {
    if (_hasScanned) return;
    final code = capture.barcodes.first.rawValue;
    if (code != null) {
      _hasScanned = true;
      await Future.delayed(const Duration(microseconds: 1200));
      if (mounted) {
        context.router.pop(code);
      }
    }
  }

  @override
  Future<void> dispose() async {
    super.dispose();
    await controller?.dispose();
    controller = null;
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Rect scanWindow = Rect.fromCenter(
      center: MediaQuery.sizeOf(context).center(const Offset(0, -100)),
      width: 300,
      height: 200,
    );

    return Scaffold(
      body: Stack(
        children: [
          MobileScanner(
            scanWindow: scanWindow,
            controller: controller,
            errorBuilder: (context, error) {
              return ScannerErrorWidget(error: error);
            },
            fit: boxFit,
          ),
          BarcodeOverlay(controller: controller!, boxFit: boxFit),
          ScanWindowOverlay(
            scanWindow: scanWindow,
            controller: controller!,
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 200,
              color: const Color.fromRGBO(0, 0, 0, 0.4),
              child: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20),
                        child: ScannedBarcodeLabel(
                          barcodes: controller!.barcodes,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 40, bottom: 20),
                        child: ToggleFlashlightButton(controller: controller!),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Scan Barcode',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const CloseIconButton(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
