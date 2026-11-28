import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:synentry_app/core/router/router.dart';

import '../viewmodels/profile_viewmodel.dart';
import '../widgets/profile_avatar_view.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final ProfileViewModel _viewModel;

  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;

  final ImagePicker _imagePicker = ImagePicker();
  String? _selectedImageUrl;
  bool _isPhotoChanged = false;
  bool _isPickingImage = false;

  static const Color _primaryPurple = Color(0xFF6727E1);
  static const Color _darkNavy = Color(0xFF0F172A);
  static const Color _neutralGrey = Color(0xFF64748B);

  @override
  void initState() {
    super.initState();
    _viewModel = ProfileViewModel();
    _nameController = TextEditingController(text: _viewModel.profile.name);
    _phoneController =
        TextEditingController(text: _viewModel.profile.phoneNumber);
    _selectedImageUrl = _viewModel.profile.profileImageUrl;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  String _computeInitials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2 && parts[0].isNotEmpty && parts[1].isNotEmpty) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    } else if (parts.isNotEmpty && parts[0].isNotEmpty) {
      return parts[0][0].toUpperCase();
    }
    return 'AS';
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      setState(() {
        _isPickingImage = true;
      });

      final XFile? pickedFile = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
        preferredCameraDevice: CameraDevice.front,
      );

      if (pickedFile != null) {
        setState(() {
          _selectedImageUrl = pickedFile.path;
          _isPhotoChanged = true;
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(
                    Icons.check_circle_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    source == ImageSource.camera
                        ? 'Photo captured successfully!'
                        : 'Image selected from gallery!',
                  ),
                ],
              ),
              backgroundColor: const Color(0xFF10B981),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              duration: const Duration(seconds: 2),
            ),
          );
        }
      }
    } on PlatformException catch (e) {
      if (mounted) {
        _handlePermissionOrPlatformError(e, source);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to pick image: $e'),
            backgroundColor: const Color(0xFFEF4444),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isPickingImage = false;
        });
      }
    }
  }

  void _handlePermissionOrPlatformError(
    PlatformException error,
    ImageSource source,
  ) {
    final isCamera = source == ImageSource.camera;
    final code = error.code.toLowerCase();

    String title = isCamera ? 'Camera Access Denied' : 'Gallery Access Denied';
    String message;

    if (code.contains('camera_access_denied') ||
        code.contains('permission_denied')) {
      message = isCamera
          ? 'Camera permission is required to capture a photo. Please grant camera permission in your device App Settings.'
          : 'Storage / Photos permission is required to select an image. Please grant photos access in your device App Settings.';
    } else if (code.contains('camera_access_restricted')) {
      message = 'Camera access is restricted on this device.';
    } else {
      message = error.message ??
          (isCamera
              ? 'Unable to access camera on this device. Please check app permissions.'
              : 'Unable to access photo gallery on this device. Please check app permissions.');
    }

    showDialog<void>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(
              isCamera ? Icons.camera_alt_rounded : Icons.photo_library_rounded,
              color: const Color(0xFFEF4444),
              size: 24,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: _darkNavy,
                ),
              ),
            ),
          ],
        ),
        content: Text(
          message,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 14,
            color: Color(0xFF475569),
            height: 1.4,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(),
            child: const Text(
              'OK',
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w700,
                color: _primaryPurple,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showImagePickerOptions() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 44,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE2E8F0),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Change Profile Photo',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: _darkNavy,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Choose a source to capture or select a photo',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13,
                    color: _neutralGrey,
                  ),
                ),
                const SizedBox(height: 18),

                // Option 1: Device Camera
                _buildSourceTile(
                  icon: Icons.camera_alt_rounded,
                  iconBg: const Color(0xFFF3E8FF),
                  iconColor: _primaryPurple,
                  title: 'Take Photo (Camera)',
                  subtitle: 'Open device camera to capture photo',
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    _pickImage(ImageSource.camera);
                  },
                ),
                const SizedBox(height: 10),

                // Option 2: Device Gallery
                _buildSourceTile(
                  icon: Icons.photo_library_rounded,
                  iconBg: const Color(0xFFE0E7FF),
                  iconColor: const Color(0xFF4F46E5),
                  title: 'Choose from Gallery',
                  subtitle: 'Select an image from device gallery',
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    _pickImage(ImageSource.gallery);
                  },
                ),
                const SizedBox(height: 10),

                // Option 3: Preset Avatars
                _buildSourceTile(
                  icon: Icons.face_retouching_natural_rounded,
                  iconBg: const Color(0xFFFEF3C7),
                  iconColor: const Color(0xFFD97706),
                  title: 'Choose SyNentry Avatar',
                  subtitle: 'Pick from styled explorer badges',
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    _showAvatarPresetsSheet();
                  },
                ),

                // Option 4: Remove photo if set
                if (_selectedImageUrl != null) ...[
                  const SizedBox(height: 10),
                  _buildSourceTile(
                    icon: Icons.delete_outline_rounded,
                    iconBg: const Color(0xFFFEE2E2),
                    iconColor: const Color(0xFFDC2626),
                    title: 'Remove Photo',
                    subtitle: 'Reset to default initials',
                    onTap: () {
                      Navigator.of(sheetContext).pop();
                      setState(() {
                        _selectedImageUrl = null;
                        _isPhotoChanged = true;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Profile photo reset to initials'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSourceTile({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      color: _darkNavy,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 12,
                      color: _neutralGrey,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: Color(0xFF94A3B8),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  void _showAvatarPresetsSheet() {
    final presets = [
      {'key': 'preset:explorer', 'name': 'Explorer', 'icon': Icons.explore_rounded, 'color': const Color(0xFF8B5CF6)},
      {'key': 'preset:scholar', 'name': 'Scholar', 'icon': Icons.school_rounded, 'color': const Color(0xFF3B82F6)},
      {'key': 'preset:innovator', 'name': 'Innovator', 'icon': Icons.lightbulb_rounded, 'color': const Color(0xFFF59E0B)},
      {'key': 'preset:creative', 'name': 'Creative', 'icon': Icons.palette_rounded, 'color': const Color(0xFFEC4899)},
      {'key': 'preset:tech', 'name': 'Techie', 'icon': Icons.code_rounded, 'color': const Color(0xFF10B981)},
    ];

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (presetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Choose SyNentry Avatar',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: _darkNavy,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Select an avatar badge that represents your journey',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13,
                    color: _neutralGrey,
                  ),
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 14,
                  runSpacing: 14,
                  children: presets.map((p) {
                    final key = p['key'] as String;
                    final name = p['name'] as String;
                    final icon = p['icon'] as IconData;
                    final color = p['color'] as Color;
                    final isSelected = _selectedImageUrl == key;

                    return InkWell(
                      onTap: () {
                        Navigator.of(presetContext).pop();
                        setState(() {
                          _selectedImageUrl = key;
                          _isPhotoChanged = true;
                        });
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? _primaryPurple.withValues(alpha: 0.1)
                              : const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSelected
                                ? _primaryPurple
                                : const Color(0xFFE2E8F0),
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircleAvatar(
                              radius: 16,
                              backgroundColor: color,
                              child: Icon(icon, size: 18, color: Colors.white),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              name,
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 13.5,
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w600,
                                color: isSelected ? _primaryPurple : _darkNavy,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }

  void _saveProfile() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final newName = _nameController.text.trim();
    final newPhone = _phoneController.text.trim();

    _viewModel.updateProfile(
      name: newName,
      phone: newPhone,
      imageUrl: _selectedImageUrl,
      clearImage: _selectedImageUrl == null && _isPhotoChanged,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.check_circle_rounded, color: Colors.white, size: 20),
            SizedBox(width: 10),
            Text('Profile updated successfully!'),
          ],
        ),
        backgroundColor: const Color(0xFF10B981),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );

    // Return to Profile Screen
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRouter.profile);
    }
  }

  void _cancelEditing() {
    // Return to Profile Screen without saving
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRouter.profile);
    }
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    final displayInitials = _computeInitials(_nameController.text);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: _darkNavy,
            size: 20,
          ),
          onPressed: _cancelEditing,
        ),
        title: const Text(
          'Edit Profile',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 19,
            fontWeight: FontWeight.w800,
            color: _darkNavy,
            letterSpacing: -0.3,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 10),

                      // Profile Avatar with Camera badge and Loading state
                      Center(
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            ProfileAvatarView(
                              size: 106,
                              imageUrl: _selectedImageUrl,
                              initials: displayInitials,
                              showEditBadge: !_isPickingImage,
                              onBadgeTap: _showImagePickerOptions,
                              onTap: _showImagePickerOptions,
                            ),
                            if (_isPickingImage)
                              Container(
                                width: 106,
                                height: 106,
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.35),
                                  shape: BoxShape.circle,
                                ),
                                child: const Center(
                                  child: CircularProgressIndicator(
                                    strokeWidth: 3,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 10),
                      TextButton.icon(
                        onPressed: _isPickingImage ? null : _showImagePickerOptions,
                        icon: const Icon(
                          Icons.camera_alt_outlined,
                          size: 16,
                          color: _primaryPurple,
                        ),
                        label: const Text(
                          'Change Profile Photo',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: _primaryPurple,
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Edit Form Fields Card
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(22),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.04),
                              blurRadius: 18,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Full Name Field
                            const Text(
                              'Full Name',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF334155),
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _nameController,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: _darkNavy,
                              ),
                              onChanged: (_) => setState(() {}),
                              decoration: InputDecoration(
                                prefixIcon: const Icon(
                                  Icons.person_outline_rounded,
                                  color: _neutralGrey,
                                  size: 20,
                                ),
                                hintText: 'Enter your name',
                                hintStyle: const TextStyle(
                                  fontFamily: 'Inter',
                                  color: Color(0xFF94A3B8),
                                  fontSize: 14.5,
                                ),
                                filled: true,
                                fillColor: const Color(0xFFF8FAFC),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 14,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFE2E8F0),
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFE2E8F0),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: const BorderSide(
                                    color: _primaryPurple,
                                    width: 1.8,
                                  ),
                                ),
                              ),
                              validator: (val) {
                                if (val == null || val.trim().isEmpty) {
                                  return 'Name is required';
                                }
                                return null;
                              },
                            ),

                            const SizedBox(height: 20),

                            // Phone Number Field
                            const Text(
                              'Phone Number',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF334155),
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _phoneController,
                              keyboardType: TextInputType.phone,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: _darkNavy,
                              ),
                              decoration: InputDecoration(
                                prefixIcon: const Icon(
                                  Icons.phone_outlined,
                                  color: _neutralGrey,
                                  size: 20,
                                ),
                                hintText: 'e.g. +91 98765 43210',
                                hintStyle: const TextStyle(
                                  fontFamily: 'Inter',
                                  color: Color(0xFF94A3B8),
                                  fontSize: 14.5,
                                ),
                                filled: true,
                                fillColor: const Color(0xFFF8FAFC),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 14,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFE2E8F0),
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFE2E8F0),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: const BorderSide(
                                    color: _primaryPurple,
                                    width: 1.8,
                                  ),
                                ),
                              ),
                              validator: (val) {
                                if (val == null || val.trim().isEmpty) {
                                  return 'Phone number is required';
                                }
                                if (val.trim().length < 6) {
                                  return 'Enter a valid phone number';
                                }
                                return null;
                              },
                            ),

                            const SizedBox(height: 12),
                            const Text(
                              'Your phone number is used for account verification and critical updates.',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 12,
                                color: Color(0xFF94A3B8),
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),

            // Fixed Bottom Actions: Update Profile & Cancel
            Container(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -3),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Update Profile Button
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: _saveProfile,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primaryPurple,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        'Update Profile',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Cancel Button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton(
                      onPressed: _cancelEditing,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: _neutralGrey,
                        side: const BorderSide(color: Color(0xFFCBD5E1)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
