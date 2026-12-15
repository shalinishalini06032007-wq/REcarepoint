
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:recarepoint/widgets/profile_textfiled.dart';
import 'package:recarepoint/services/cloudinary_services.dart';
import 'package:recarepoint/services/profile_services.dart';

class EditPage extends StatefulWidget {
  final String name;
  final String email;
  final String phone;
  final String vehicleNumber;
  final String vehicleModel;

  const EditPage({
    super.key,
    required this.name,
    required this.email,
    required this.phone,
    required this.vehicleNumber,
    required this.vehicleModel,
  });

  @override
  State<EditPage> createState() => _EditPageState();
}

class _EditPageState extends State<EditPage> {
  static const Color primaryColor = Color(0xFFB3262D);
  static const Color backgroundColor = Color(0xFFF5F1E8);

  late TextEditingController nameController;
  late TextEditingController vehicleController;
  late TextEditingController modelController;
  late TextEditingController phoneController;
  late TextEditingController emailController;

  File? profileImage;
  final ImagePicker picker = ImagePicker();

  bool isUploading = false;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.name);
    vehicleController =
        TextEditingController(text: widget.vehicleNumber);
    modelController =
        TextEditingController(text: widget.vehicleModel);
    phoneController = TextEditingController(text: widget.phone);
    emailController = TextEditingController(text: widget.email);
  }

  // Image Picker
  Future<void> pickImage(ImageSource source) async {
    try {
      final XFile? image = await picker.pickImage(
        source: source,
        imageQuality: 80,
      );

      if (image != null && mounted) {
        setState(() {
          profileImage = File(image.path);
        });
      }
    } catch (e) {
      debugPrint("Image Picker Error: $e");

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Image selection failed: $e")),
      );
    }
  }

  // Camera and Gallery Options
  void showImageOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  "Choose Profile Photo",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(
                  Icons.camera_alt,
                  color: primaryColor,
                ),
                title: const Text("Camera"),
                onTap: () {
                  Navigator.pop(context);
                  pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.photo,
                  color: primaryColor,
                ),
                title: const Text("Gallery"),
                onTap: () {
                  Navigator.pop(context);
                  pickImage(ImageSource.gallery);
                },
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  // Upload Image and Save Profile
  Future<void> saveChanges() async {
    if (isUploading) return;

    setState(() {
      isUploading = true;
    });

    try {
      String imageUrl = '';

      if (profileImage != null) {
        imageUrl = await CloudinaryServices().uploadImage(profileImage!);
      }

      final profileData = <String, dynamic>{
        'name': nameController.text.trim(),
        'email': emailController.text.trim(),
        'phone': phoneController.text.trim(),
        'vehicleNumber': vehicleController.text.trim(),
        'vehicleModel': modelController.text.trim(),
        'updatedAt': DateTime.now(),
      };

      if (imageUrl.isNotEmpty) {
        profileData['profileImageUrl'] = imageUrl;
      }

      await ProfileServices().saveProfile(profileData);

      if (!mounted) return;

      Navigator.pop(context, {
        'name': nameController.text.trim(),
        'email': emailController.text.trim(),
        'phone': phoneController.text.trim(),
        'vehicleNumber': vehicleController.text.trim(),
        'vehicleModel': modelController.text.trim(),
        if (imageUrl.isNotEmpty) 'profileImageUrl': imageUrl,
      });
    } catch (e) {
      debugPrint("Profile Save Error: $e");

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Unable to save profile: $e")),
      );

      setState(() {
        isUploading = false;
      });
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    vehicleController.dispose();
    modelController.dispose();
    phoneController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Edit Profile",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Image
            Center(
              child: Column(
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 52,
                        backgroundColor: Colors.white,
                        backgroundImage: profileImage != null
                            ? FileImage(profileImage!)
                            : null,
                        child: profileImage == null
                            ? const Icon(
                                Icons.person,
                                size: 55,
                                color: Colors.grey,
                              )
                            : null,
                      ),

                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: InkWell(
                          onTap: isUploading ? null : showImageOptions,
                          child: const CircleAvatar(
                            radius: 17,
                            backgroundColor: primaryColor,
                            child: Icon(
                              Icons.camera_alt,
                              size: 18,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  InkWell(
                    onTap: isUploading ? null : showImageOptions,
                    child: const Text(
                      "Change Profile Photo",
                      style: TextStyle(
                        color: primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Personal Information
            const Text(
              "Personal Information",
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 18),

            ProfileTextField(
              label: "Full Name",
              hint: "Enter your name",
              icon: Icons.person_outline,
              controller: nameController,
            ),

            const SizedBox(height: 18),

            ProfileTextField(
              label: "Phone Number",
              hint: "Enter phone number",
              icon: Icons.phone_outlined,
              controller: phoneController,
            ),

            const SizedBox(height: 18),

            ProfileTextField(
              label: "Email Address",
              hint: "Enter email address",
              icon: Icons.email_outlined,
              controller: emailController,
            ),

            const SizedBox(height: 28),

            // Vehicle Information
            const Text(
              "Vehicle Information",
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 18),

            ProfileTextField(
              label: "Vehicle Number",
              hint: "TN 00 AB 1234",
              icon: Icons.directions_car_outlined,
              controller: vehicleController,
            ),

            const SizedBox(height: 18),

            ProfileTextField(
              label: "Vehicle Model",
              hint: "Eg: Honda Activa",
              icon: Icons.two_wheeler,
              controller: modelController,
            ),

            const SizedBox(height: 35),

            // Save Button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: isUploading ? null : saveChanges,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: isUploading
                    ? const SizedBox(
                        height: 23,
                        width: 23,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Text(
                        "Save Changes",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
