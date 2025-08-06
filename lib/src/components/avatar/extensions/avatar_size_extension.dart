import '../enums/enums.dart';

/// Extension to map AvatarSize to dimensions and styling.
extension AvatarSizeExtension on AvatarSize {
  /// Returns the width and height in pixels for the avatar container.
  double get dimension {
    switch (this) {
      case AvatarSize.xs:
        return 24.0;
      case AvatarSize.sm:
        return 32.0;
      case AvatarSize.base:
        return 40.0;
      case AvatarSize.lg:
        return 48.0;
      case AvatarSize.xl:
        return 56.0;
      case AvatarSize.x2xl:
        return 64.0;
      case AvatarSize.x3xl:
        return 80.0;
    }
  }

  /// Returns the border radius for square avatars.
  double get borderRadius {
    switch (this) {
      case AvatarSize.xs:
      case AvatarSize.sm:
        return 4.0;
      case AvatarSize.base:
      case AvatarSize.lg:
        return 6.0;
      case AvatarSize.xl:
      case AvatarSize.x2xl:
      case AvatarSize.x3xl:
        return 8.0;
    }
  }

  /// Returns the size of the status indicator dot.
  double get statusIndicatorSize {
    switch (this) {
      case AvatarSize.xs:
        return 10.0;
      case AvatarSize.sm:
        return 12.0;
      case AvatarSize.base:
        return 14.0;
      case AvatarSize.lg:
        return 16.0;
      case AvatarSize.xl:
        return 18.0;
      case AvatarSize.x2xl:
        return 20.0;
      case AvatarSize.x3xl:
        return 24.0;
    }
  }
}
