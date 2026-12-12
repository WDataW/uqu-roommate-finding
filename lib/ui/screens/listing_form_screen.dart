import 'dart:math';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:roommateapp/models/branches.dart';
import 'package:roommateapp/models/listing.dart';
import 'package:roommateapp/services/alert_service.dart';
import 'package:roommateapp/services/image_service.dart';
import 'package:roommateapp/services/listing_service.dart';
import 'package:roommateapp/ui/styles.dart';
import 'package:roommateapp/ui/widgets/app_page.dart';
import 'package:roommateapp/ui/widgets/fullwidth_button.dart';
import 'package:roommateapp/ui/widgets/gender_selector.dart';
import 'package:roommateapp/ui/widgets/labeled_dropdown.dart';
import 'package:roommateapp/ui/widgets/labeled_input.dart';
import 'package:roommateapp/ui/widgets/listing_images_picker.dart';
import 'package:roommateapp/ui/widgets/option_toggle.dart';
import 'package:roommateapp/ui/widgets/secondary_heading.dart';
import 'package:roommateapp/ui/widgets/secondary_text.dart';

// default services; tests pass fakes instead
String? _currentUserId() => FirebaseAuth.instance.currentUser?.uid;

Future<XFile?> _pickImage() =>
    ImagePicker().pickImage(source: ImageSource.gallery);

Future<List<XFile>> _pickImages(int limit) =>
    ImagePicker().pickMultiImage(limit: limit);

// existing images by slot; a slot with no image is null
Future<List<String?>> _fetchImages(String userId) {
  return Future.wait(
    List.generate(listingImageSlots, (slot) async {
      try {
        return await fetchImageUrl(userId: userId, slot: slot);
      } catch (_) {
        return null;
      }
    }),
  );
}

// slot 0 is the main image, it also gets a small thumbnail
Future<String?> _uploadSlot(XFile file, int slot) => slot == 0
    ? uploadThumbnail(file: file)
    : uploadImage(file: file, slot: slot);

const _furnished = 'مفروش';
const _unfurnished = 'غير مفروش';

/// Creates a new listing, or edits [Listing] passed as the route argument.
class ListingFormScreen extends StatefulWidget {
  const ListingFormScreen({
    super.key,
    this.currentUserId = _currentUserId,
    this.pickImage = _pickImage,
    this.pickImages = _pickImages,
    this.fetchImages = _fetchImages,
    this.uploadSlot = _uploadSlot,
    this.onCreate = createListing,
    this.onUpdate = updateListing,
  });

  final String? Function() currentUserId;
  final Future<XFile?> Function() pickImage;
  final Future<List<XFile>> Function(int limit) pickImages;
  final Future<List<String?>> Function(String userId) fetchImages;
  final Future<String?> Function(XFile file, int slot) uploadSlot;
  final Future<String?> Function({required Listing listing}) onCreate;
  final Future<String?> Function({required Listing listing}) onUpdate;

  @override
  State<ListingFormScreen> createState() => _ListingFormScreenState();
}

class _ListingFormScreenState extends State<ListingFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _location = TextEditingController();
  final _rent = TextEditingController();
  final _rooms = TextEditingController();
  final _bathrooms = TextEditingController();
  final _roommates = TextEditingController();
  final _description = TextEditingController();

  final List<SlotImage?> _images = List.filled(listingImageSlots, null);
  Listing? _editing;
  bool _started = false;
  String _gender = 'male';
  String? _branch;
  String? _furnishedOption;

  bool get _isEditing => _editing != null;

  // fill the form from the listing passed in (edit mode)
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;

    final listing = ModalRoute.of(context)?.settings.arguments;
    if (listing is! Listing) return;

    _editing = listing;
    _location.text = listing.location;
    _rent.text = '${listing.rentShare}';
    _rooms.text = '${listing.rooms}';
    _bathrooms.text = '${listing.bathrooms}';
    _roommates.text = '${listing.currentRoommates}';
    _description.text = listing.description;
    _gender = listing.gender;
    _branch = listing.branch;
    _furnishedOption = listing.furnished ? _furnished : _unfurnished;
    _loadExistingImages(listing.id);
  }

  Future<void> _loadExistingImages(String userId) async {
    final urls = await widget.fetchImages(userId);
    if (!mounted) return;
    setState(() {
      for (var i = 0; i < listingImageSlots && i < urls.length; i++) {
        final url = urls[i];
        // don't overwrite an image the user already picked meanwhile
        if (url != null && _images[i] == null) {
          _images[i] = SlotImage.uploaded(url);
        }
      }
    });
  }

  @override
  void dispose() {
    for (final c in [
      _location,
      _rent,
      _rooms,
      _bathrooms,
      _roommates,
      _description,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  // a full box gets its image replaced; an empty box lets the user pick
  // several images, which fill the empty boxes in order (main box first)
  Future<void> _onTapSlot(int slot) async {
    if (_images[slot] != null) {
      final file = await widget.pickImage();
      if (file == null) return;
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      setState(() => _images[slot] = SlotImage.picked(file, bytes));
      return;
    }

    final empty = [
      for (var i = 0; i < listingImageSlots; i++)
        if (_images[i] == null) i,
    ];
    final files = await widget.pickImages(empty.length);
    final count = min(files.length, empty.length);
    final picked = [
      for (var i = 0; i < count; i++)
        SlotImage.picked(files[i], await files[i].readAsBytes()),
    ];
    if (!mounted) return;
    setState(() {
      for (var i = 0; i < count; i++) {
        _images[empty[i]] = picked[i];
      }
    });
  }

  void _onGenderChanged(String arabic) {
    final gender = arabic == 'إناث' ? 'female' : 'male';
    setState(() {
      _gender = gender;
      // a branch from the other gender's list isn't valid anymore
      if (!branches[gender]!.containsKey(_branch)) _branch = null;
    });
  }

  Future<void> _submit() async {
    final formValid = _formKey.currentState!.validate();
    if (!formValid) return;
    if (_images[0] == null) {
      showErrorAlert('أضف صورة رئيسية واحدة على الأقل');
      return;
    }
    if (_furnishedOption == null) {
      showErrorAlert('حدد هل السكن مفروش');
      return;
    }

    final userId = widget.currentUserId();
    if (userId == null) {
      showErrorAlert('يجب تسجيل الدخول أولاً');
      return;
    }

    final listing = Listing(
      id: userId,
      gender: _gender,
      branch: _branch!,
      location: _location.text.trim(),
      description: _description.text.trim(),
      rentShare: int.parse(_rent.text.trim()),
      rooms: int.parse(_rooms.text.trim()),
      bathrooms: int.parse(_bathrooms.text.trim()),
      currentRoommates: int.parse(_roommates.text.trim()),
      furnished: _furnishedOption == _furnished,
      createdAt: _editing?.createdAt,
    );

    final error = _isEditing
        ? await widget.onUpdate(listing: listing)
        : await widget.onCreate(listing: listing);
    if (error != null) {
      showErrorAlert(error);
      return;
    }

    // upload only the images that were picked in this visit
    for (var slot = 0; slot < listingImageSlots; slot++) {
      final image = _images[slot];
      if (image == null || !image.isNew) continue;
      final uploadError = await widget.uploadSlot(image.file!, slot);
      if (uploadError != null) {
        showErrorAlert(uploadError);
        return;
      }
    }

    // replaced images may keep the same link, so drop the old cached ones
    PaintingBinding.instance.imageCache.clear();

    showSuccessAlert(_isEditing ? 'تم حفظ التعديلات' : 'تم نشر الإعلان');
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      headingText: _isEditing ? 'تعديل الإعلان' : 'إنشاء إعلان',
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: mediumSpacing,
          children: [
            const SecondaryText(text: 'الحقول المعلّمة بـ * مطلوبة'),
            const SecondaryHeading(text: 'صور السكن'),
            ListingImagesPicker(images: _images, onTap: _onTapSlot),
            const SizedBox(height: smallPadding),
            const SecondaryHeading(text: 'تفاصيل السكن'),
            LabeledInput(
              label: 'الموقع *',
              type: 'text',
              hint: 'الحي والعنوان',
              controller: _location,
            ),
            GenderSelector(
              selectedGender: _gender == 'female' ? 'إناث' : 'ذكور',
              onChanged: _onGenderChanged,
            ),
            LabeledDropdown(
              label: 'فرع جامعة أم القرى *',
              hint: 'اختر الفرع',
              items: branches[_gender]!,
              value: _branch,
              onChanged: (v) => setState(() => _branch = v),
            ),
            LabeledInput(
              label: 'حصة الإيجار الشهرية (ريال) *',
              type: 'number',
              hint: 'أدخل المبلغ',
              controller: _rent,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: mediumPadding,
              children: [
                Expanded(
                  child: LabeledInput(
                    label: 'عدد الغرف *',
                    type: 'number',
                    hint: 'العدد',
                    controller: _rooms,
                  ),
                ),
                Expanded(
                  child: LabeledInput(
                    label: 'عدد الحمامات *',
                    type: 'number',
                    hint: 'العدد',
                    controller: _bathrooms,
                  ),
                ),
              ],
            ),
            LabeledInput(
              label: 'عدد السكان الحاليين *',
              type: 'number',
              hint: 'العدد',
              controller: _roommates,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: smallPadding,
              children: [
                const Text(
                  'هل السكن مفروش؟ *',
                  style: TextStyle(
                    fontSize: baseFontSize,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),
                OptionToggle(
                  options: const [_furnished, _unfurnished],
                  selected: _furnishedOption,
                  onChanged: (v) => setState(() => _furnishedOption = v),
                ),
              ],
            ),
            LabeledInput(
              label: 'وصف السكن *',
              type: 'multiline',
              hint: 'اكتب تفاصيل السكن وملاحظاتك',
              controller: _description,
            ),
            const SizedBox(height: largePadding),
            const Text(
              'يمكنك امتلاك إعلان واحد فقط',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: baseFontSize * 0.75,
                color: primaryColor,
              ),
            ),
            Column(
              spacing: smallPadding,
              children: [
                FullWidthButton.network(
                  text: _isEditing ? 'حفظ التعديلات' : 'نشر الإعلان',
                  onTap: _submit,
                ),
                FullWidthButton.secondary(
                  text: 'إلغاء',
                  onTap: () => Navigator.pop(context),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
