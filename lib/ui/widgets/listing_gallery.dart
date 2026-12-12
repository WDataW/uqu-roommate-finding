import 'package:flutter/material.dart';
import 'package:roommateapp/services/image_service.dart';
import 'package:roommateapp/ui/styles.dart';
import 'package:roommateapp/ui/widgets/image_placeholder.dart';
import 'package:roommateapp/ui/widgets/network_image_box.dart';

// how many storage slots to look through (images/<userId>/<slot>)
const _maxImageSlots = 6;

// slots that don't exist throw in getDownloadURL, so they are skipped
Future<List<String>> _fetchAllImages(String userId) async {
  final urls = await Future.wait(
    List.generate(_maxImageSlots, (slot) async {
      try {
        return await fetchImageUrl(userId: userId, slot: slot);
      } catch (_) {
        return null;
      }
    }),
  );
  return urls.whereType<String>().toList();
}

/// Main image with a "1 / N" counter, plus a thumbnail strip underneath.
/// [userId] is the listing's id (a listing is keyed by its owner's uid).
class ListingGallery extends StatefulWidget {
  const ListingGallery({
    super.key,
    required this.userId,
    this.fetchImages = _fetchAllImages,
  });

  final String userId;
  final Future<List<String>> Function(String userId) fetchImages;

  @override
  State<ListingGallery> createState() => _ListingGalleryState();
}

class _ListingGalleryState extends State<ListingGallery> {
  late Future<List<String>> _images;
  int _selected = 0;

  @override
  void initState() {
    super.initState();
    _images = widget.fetchImages(widget.userId);
  }

  @override
  void didUpdateWidget(covariant ListingGallery oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.userId != widget.userId) {
      _selected = 0;
      _images = widget.fetchImages(widget.userId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<String>>(
      future: _images,
      builder: (context, snapshot) {
        final urls = snapshot.data ?? const <String>[];
        if (urls.isEmpty) {
          return ImagePlaceholder(
            loading: snapshot.connectionState == ConnectionState.waiting,
          );
        }

        final selected = _selected.clamp(0, urls.length - 1);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: smallPadding,
          children: [
            Stack(
              children: [
                NetworkImageBox(url: urls[selected]),
                PositionedDirectional(
                  bottom: smallPadding,
                  end: smallPadding,
                  child: _Counter(current: selected + 1, total: urls.length),
                ),
              ],
            ),
            if (urls.length > 1)
              _Thumbnails(
                urls: urls,
                selected: selected,
                onSelect: (i) => setState(() => _selected = i),
              ),
          ],
        );
      },
    );
  }
}

class _Counter extends StatelessWidget {
  const _Counter({required this.current, required this.total});

  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: mediumPadding,
        vertical: smallPadding / 2,
      ),
      decoration: BoxDecoration(
        color: textColor,
        borderRadius: BorderRadius.circular(largeRadius),
      ),
      child: Text(
        '$current / $total',
        textDirection: TextDirection.ltr,
        style: const TextStyle(
          fontSize: baseFontSize * 0.875,
          fontWeight: FontWeight.bold,
          color: containerColor,
        ),
      ),
    );
  }
}

class _Thumbnails extends StatelessWidget {
  const _Thumbnails({
    required this.urls,
    required this.selected,
    required this.onSelect,
  });

  final List<String> urls;
  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: mediumPadding,
      children: [
        Flexible(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: smallPadding,
              children: [
                for (var i = 0; i < urls.length; i++)
                  _Thumb(
                    url: urls[i],
                    isSelected: i == selected,
                    onTap: () => onSelect(i),
                  ),
              ],
            ),
          ),
        ),
        const Text(
          'صور السكن',
          style: TextStyle(fontSize: baseFontSize, color: secondaryTextColor),
        ),
      ],
    );
  }
}

class _Thumb extends StatelessWidget {
  const _Thumb({
    required this.url,
    required this.isSelected,
    required this.onTap,
  });

  final String url;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 60,
        height: 48,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(smallRadius),
          border: Border.all(
            color: isSelected ? primaryColor : borderColor,
            width: 2,
          ),
        ),
        child: Image.network(
          url,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.broken_image, size: 16),
        ),
      ),
    );
  }
}
