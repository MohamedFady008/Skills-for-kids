import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:file_picker/file_picker.dart';

import '../auth/items.dart';
import '../home/home_controller.dart';

class ProfileController extends GetxController {
  final userName = RxString('');
  final userCity = RxString('');
  final profileImageUrl = RxString('');
  final dropdownValue = RxString('');

  final _firestore = FirebaseFirestore.instance;
  final _storage = FirebaseStorage.instance;
  final _auth = FirebaseAuth.instance;
  final homeController = Get.put(HomeController());

  @override
  void onInit() {
    super.onInit();
    fetchUserData();
  }

  Future<void> fetchUserData() async {
    try {
      final docId = _auth.currentUser?.uid;
      final snapshot = await _firestore.collection('users').doc(docId).get();

      if (snapshot.exists) {
        final data = snapshot.data()!;
        userName.value = data['name'] ?? '';
        userCity.value = data['city'] ?? '';
        profileImageUrl.value = data['profileImageUrl'] ?? '';
        dropdownValue.value = userCity.value;
      } else {}
    } catch (e) {
      //
    }
  }

  Future<void> pickImage() async {
    try {
      final result = await FilePicker.platform.pickFiles(type: FileType.image);
      if (result != null && result.files.single.path != null) {
        await uploadImage(File(result.files.single.path!));
      }
    } catch (e) {
      _showErrorSnackBar('Failed to pick image. Please try again.');
    }
  }

  Future<void> uploadImage(File imageFile) async {
    try {
      final userId = _auth.currentUser?.uid;
      final storageRef = _storage.ref().child('profile_images/$userId.jpg');

      final uploadTask = storageRef.putFile(imageFile);
      final snapshot = await uploadTask;
      final imageUrl = await snapshot.ref.getDownloadURL();

      profileImageUrl.value = imageUrl;
      await _firestore
          .collection('users')
          .doc(userId)
          .update({'profileImageUrl': imageUrl});
    } catch (e) {
      //
    }
  }

  Future<void> editField(
      TextEditingController controller, String labelText) async {
    controller.text = labelText == 'Name' ? userName.value : userCity.value;

    await Get.dialog(
      AlertDialog(
        backgroundColor: const Color(0xff0a1d26),
        title: Text('Edit your $labelText',
            style: const TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (labelText == 'Name')
              _buildNameTextField(controller)
            else
              _buildCityDropdown(),
            const SizedBox(height: 16),
            _buildOkButton(labelText, controller),
          ],
        ),
      ),
    );
  }

  Widget _buildNameTextField(TextEditingController controller) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.name,
      cursorColor: Colors.white,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        fillColor: const Color(0xff1b4b62),
        prefixIcon: const Icon(Icons.person, color: Colors.white),
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(24),
        ),
        labelText: 'Name',
        labelStyle: const TextStyle(color: Colors.white),
        filled: true,
      ),
      textInputAction: TextInputAction.done,
    );
  }

  Widget _buildCityDropdown() {
    return Container(
      height: 58,
      padding: const EdgeInsets.symmetric(horizontal: 25),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: const Color(0xff1b4b62),
      ),
      child: Center(
        child: DropdownButton<String>(
          value: dropdownValue.value,
          hint:
              const Text('Select City', style: TextStyle(color: Colors.white)),
          dropdownColor: const Color(0xff1b4b62),
          isExpanded: true,
          underline: const SizedBox(),
          icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
          onChanged: (String? newValue) {
            dropdownValue.value = newValue!;
            userCity.value = newValue;
          },
          items: Item.cities.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value, style: const TextStyle(color: Colors.white)),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildOkButton(String labelText, TextEditingController controller) {
    return TextButton(
      style: TextButton.styleFrom(
        backgroundColor: const Color(0xff2c799e),
        fixedSize: const Size(75, 50),
      ),
      onPressed: () {
        if (labelText == 'Name') {
          userName.value = controller.text;
        } else if (labelText == 'City') {
          userCity.value = dropdownValue.value;
        }
        Get.back();
      },
      child: const Text('OK', style: TextStyle(color: Colors.white)),
    );
  }

  Future<void> updateFirestore() async {
    try {
      final userId = _auth.currentUser?.uid;
      await _firestore.collection('users').doc(userId).update({
        'name': userName.value,
        'city': userCity.value,
      });
      homeController.onInit();
      Get.snackbar(
        'Success',
        'Profile updated successfully.',
        duration: const Duration(milliseconds: 2000),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      _showErrorSnackBar('Failed to update profile. Please try again.');
    }
  }

  void _showErrorSnackBar(String message) {
    Get.snackbar('Error', message,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white);
  }
}
