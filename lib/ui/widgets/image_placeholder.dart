import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';

/// Grey box shown while an image loads or when there is none.
class ImagePlaceholder extends StatelessWidget {
  const ImagePlaceholder({super.key, required this.loading});

  final bool loading;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(mediumRadius),
      child: AspectRatio(
        aspectRatio: 16 / 10,
        child: ColoredBox(
          color: borderColor,
          child: Center(
            child: loading
                ? const CircularProgressIndicator(color: primaryColor)
                : const Icon(Icons.image_outlined, color: secondaryTextColor),
          ),
        ),
      ),
    );
  }
}
