import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:roommateapp/ui/styles.dart';

const listingImageSlots = 6;

/// One image box: either an image already uploaded ([url])
/// or a new one picked from the gallery ([file] + [bytes]).
class SlotImage {
  const SlotImage.uploaded(String this.url) : file = null, bytes = null;
  const SlotImage.picked(XFile this.file, Uint8List this.bytes) : url = null;

  final String? url;
  final XFile? file;
  final Uint8List? bytes;

  bool get isNew => file != null;
}

/// The big main image box and the 5 smaller ones under it.
/// [images] always has [listingImageSlots] items; null means an empty box.
class ListingImagesPicker extends StatelessWidget {
  const ListingImagesPicker({
    super.key,
    required this.images,
    required this.onTap,
  });

  final List<SlotImage?> images;
  final ValueChanged<int> onTap;

  static const _labelStyle = TextStyle(
    fontSize: baseFontSize,
    fontWeight: FontWeight.w600,
    color: textColor,
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: smallPadding,
      children: [
        const Text('الصورة الرئيسية *', style: _labelStyle),
        AspectRatio(
          aspectRatio: 16 / 7,
          child: _ImageBox(
            key: const Key('image-slot-0'),
            image: images[0],
            emptyText: 'إضافة صورة رئيسية',
            onTap: () => onTap(0),
          ),
        ),
        const SizedBox(height: smallPadding),
        const Text('صور إضافية — حتى 5 صور', style: _labelStyle),
        Row(
          spacing: smallPadding,
          children: [
            for (var i = 1; i < listingImageSlots; i++)
              Expanded(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: _ImageBox(
                    key: Key('image-slot-$i'),
                    image: images[i],
                    onTap: () => onTap(i),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _ImageBox extends StatelessWidget {
  const _ImageBox({
    super.key,
    required this.image,
    required this.onTap,
    this.emptyText,
  });

  final SlotImage? image;
  final VoidCallback onTap;
  final String? emptyText;

  @override
  Widget build(BuildContext context) {
    final image = this.image;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(mediumRadius),
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: containerColor,
          borderRadius: BorderRadius.circular(mediumRadius),
          border: Border.all(color: borderColor),
        ),
        child: image == null
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: smallPadding,
                children: [
                  const Icon(Icons.add, color: primaryColor),
                  if (emptyText != null)
                    Text(
                      emptyText!,
                      style: const TextStyle(
                        fontSize: baseFontSize,
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                      ),
                    ),
                ],
              )
            : image.isNew
            ? Image.memory(image.bytes!, fit: BoxFit.cover, cacheWidth: 800)
            : Image.network(
                image.url!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.broken_image, color: secondaryTextColor),
              ),
      ),
    );
  }
}
