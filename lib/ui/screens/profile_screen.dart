
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:roommateapp/models/app_user.dart';
import 'package:roommateapp/services/user_service.dart';
import 'package:roommateapp/services/auth_service.dart';

import 'package:roommateapp/ui/styles.dart';
import 'package:roommateapp/ui/widgets/app_container.dart';
import 'package:roommateapp/ui/widgets/app_page.dart';
import 'package:roommateapp/ui/widgets/circled_icon.dart';
import 'package:roommateapp/ui/widgets/fullwidth_button.dart';
import 'package:roommateapp/ui/widgets/icon_double_text.dart';
import 'package:roommateapp/ui/widgets/labeled_input.dart';
import 'package:roommateapp/ui/widgets/secondary_heading.dart';
import 'package:roommateapp/ui/widgets/logout_popup.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  AppUser? _user;

  bool _isLoading = true;
  bool _isEditing = false;
  String? _loadError;

  @override
  void initState() {
    super.initState();
    _fetchProfile();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _fetchProfile() async {
    try {
      final currentUser = FirebaseAuth.instance.currentUser;

      if (currentUser == null) {
        throw Exception('يجب تسجيل الدخول أولاً');
      }

      final user = await fetchUser(id: currentUser.uid);

      if (user == null) {
        throw Exception('لم يتم العثور على بيانات المستخدم');
      }

      if (!mounted) return;

      setState(() {
        _user = user;
        _nameController.text = user.name;
        _phoneController.text = user.phone;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _loadError = e.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  void _startEditing() {
    _nameController.text = _user!.name;
    _phoneController.text = _user!.phone;

    setState(() => _isEditing = true);
  }

  void _cancelEditing() {
    _nameController.text = _user!.name;
    _phoneController.text = _user!.phone;

    setState(() => _isEditing = false);
  }

  Future<void> _saveChanges() async {
    if (!_formKey.currentState!.validate()) return;

    final updatedUser = AppUser(
      id: _user!.id,
      name: _nameController.text.trim(),
      phone: _phoneController.text.trim(),
    );

    final error = await updateUser(updatedUser);

    if (!mounted) return;

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error)),
      );
      return;
    }

    setState(() {
      _user = updatedUser;
      _isEditing = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم تحديث البيانات بنجاح')),
    );
  }

  // Show logout confirmation popup.
  void _showLogoutPopup() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return LogoutPopup(
          onConfirm: _confirmLogout,
        );
      },
    );
  }

  // Log out only after confirmation.
  Future<void> _confirmLogout() async {
    final error = await logOut();

    if (!mounted) return;

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error)),
      );
      return;
    }

    Navigator.pushNamedAndRemoveUntil(
      context,
      '/login',
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      headingText: 'الملف الشخصي',
      child: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: primaryColor),
            )
          : _loadError != null
              ? Center(child: Text(_loadError!))
              : _buildProfile(),
    );
  }

  Widget _buildProfile() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'معلومات حسابك وبيانات التواصل',
            style: TextStyle(
              fontSize: baseFontSize,
              color: secondaryTextColor,
            ),
          ),

          const SizedBox(height: mediumSpacing),

          _buildProfileHeader(),

          const SizedBox(height: largePadding),

          const SecondaryHeading(text: 'معلومات الحساب'),

          const SizedBox(height: mediumSpacing),

          if (_isEditing) _buildEditForm() else _buildAccountInfo(),

          const SizedBox(height: mediumSpacing),

          if (_isEditing) ...[
            FullWidthButton.network(
              text: 'حفظ التغييرات',
              onTap: _saveChanges,
            ),

            const SizedBox(height: smallPadding),

            FullWidthButton.secondary(
              text: 'إلغاء',
              onTap: _cancelEditing,
            ),
          ] else ...[
            FullWidthButton.action(
              text: 'تعديل البيانات',
              onTap: _startEditing,
            ),

            const SizedBox(height: smallPadding),

            FullWidthButton.danger(
              text: 'تسجيل الخروج',
              onTap: _showLogoutPopup,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildProfileHeader() {
    return AppContainer(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          CircledIcon(icon: Icons.person_outline),
          const SizedBox(width: 25),
          Text(
            _user!.name,
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: secondaryHeadingFontSize,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountInfo() {
    return AppContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: largePadding,
        children: [
          IconDoubleText(
            icon: Icons.person_outline,
            title: 'الاسم الكامل',
            value: _user!.name,
          ),

          IconDoubleText(
            icon: Icons.phone_outlined,
            title: 'رقم الجوال',
            value: _user!.phone,
          ),
        ],
      ),
    );
  }

  Widget _buildEditForm() {
    return AppContainer(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: mediumSpacing,
          children: [
            LabeledInput(
              label: 'الاسم الكامل',
              type: 'name',
              controller: _nameController,
            ),

            LabeledInput(
              label: 'رقم الجوال',
              type: 'phoneNumber',
              controller: _phoneController,
            ),
          ],
        ),
      ),
    );
  }
}