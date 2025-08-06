import 'package:aegov_dls_flutter/src/src.dart';
import 'package:flutter/material.dart';

class Avatar extends StatelessWidget {
  final String? src;
  final String? alt;
  final AvatarSize size;
  final AvatarShape shape;
  final AvatarStatus status;
  final VoidCallback? onTap;
  final BoxDecoration? decoration;

  const Avatar({
    super.key,
    this.src,
    this.alt,
    this.size = AvatarSize.base,
    this.shape = AvatarShape.square,
    this.status = AvatarStatus.none,
    this.onTap,
    this.decoration,
  });

  @override
  Widget build(BuildContext context) {
    final double dim = size.dimension;
    final double indicatorSize = size.statusIndicatorSize;
    final bool isRounded = shape == AvatarShape.rounded;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: status == AvatarStatus.none
            ? EdgeInsets.zero
            : EdgeInsets.all(isRounded ? 2.0 : indicatorSize / 2),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            _buildAvatarContent(dim, isRounded),
            if (status != AvatarStatus.none)
              Positioned(
                right: isRounded ? -2.0 : -indicatorSize / 2,
                top: isRounded ? -2.0 : -indicatorSize / 2,
                child: Container(
                  width: indicatorSize,
                  height: indicatorSize,
                  decoration: BoxDecoration(
                    color: status.color,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2.0),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatarContent(double dim, bool isRounded) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(
        isRounded ? dim / 2 : size.borderRadius,
      ),
      child: Container(
        width: dim,
        height: dim,
        decoration: decoration ?? BoxDecoration(color: AEColor.black.shade50),
        child: src != null
            ? Image.network(
                src!,
                width: dim,
                height: dim,
                fit: BoxFit.cover,
                semanticLabel: alt,
                errorBuilder: (_, _, _) => _fallbackAvatar(),
              )
            : _fallbackAvatar(),
      ),
    );
  }

  Widget _fallbackAvatar() => Padding(
    padding: const EdgeInsets.only(top: 2.0),
    child: Image.asset(
      'assets/images/no_user.png',
      package: 'aegov_dls_flutter',
      fit: BoxFit.cover,
    ),
  );
}
