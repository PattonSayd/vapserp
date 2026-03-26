import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/features/modules/presentation/modules_screen.dart';

void showLoading(BuildContext context) => openScalePopup(
  context,
  barrierDismissible: false,
  child: const LoadingSpinner(),
);
