import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';

class CloseIconButton extends RoundedIconButton {
  const CloseIconButton({super.key, super.onPressed})
    : super(
        icon: const Icon(Icons.clear),
        buttonType: IconButtonType.closeButton,
      );
}

class BackIconButton extends RoundedIconButton {
  const BackIconButton({super.key, super.onPressed})
    : super(
        icon: const Icon(Icons.arrow_back),
        buttonType: IconButtonType.backButton,
      );
}

class DoneIconButton extends RoundedIconButton {
  const DoneIconButton({super.key, super.onPressed})
    : super(
        icon: const Icon(Icons.check),
        buttonType: IconButtonType.doneButton,
      );
}

class ClearIconButton extends RoundedIconButton {
  const ClearIconButton({super.key, required VoidCallback onPressed})
    : super(
        icon: const Icon(Icons.delete_outlined),
        buttonType: IconButtonType.backButton,
        onPressed: onPressed,
      );
}
