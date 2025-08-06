import 'package:flutter/material.dart';

import '../enums/enums.dart';

/// Extension to map AvatarStatus to colors.
extension AvatarStatusExtension on AvatarStatus {
  Color get color {
    switch (this) {
      case AvatarStatus.online:
        return Colors.green[500]!;
      case AvatarStatus.offline:
        return Colors.red[500]!;
      case AvatarStatus.none:
        return Colors.transparent;
    }
  }
}
