import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../exams/exams.dart';

class ChildDataController extends GetxController {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  late final CollectionReference<Map<String, dynamic>> kidsCollection;

  @override
  void onInit() {
    super.onInit();
    kidsCollection = FirebaseFirestore.instance
        .collection('users')
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .collection('child');
  }

  Future<void> saveChildData() async {
    final String name = nameController.text;
    final int age = int.tryParse(ageController.text) ?? 0;

    if (name.isNotEmpty && age > 0) {
      final Map<String, dynamic> data = {'name': name, 'age': age};
      DocumentReference<Map<String, dynamic>> newDocRef =
          await kidsCollection.add(data);
      await Get.off(Exams(
        age: age,
        childId: newDocRef.id,
        childName: name,
      ));
    }
  }

  Future<void> addChild(BuildContext context) async {
    await showDialog<Map<String, int>>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xff2c799e),
          title: const Text(
            'Add Child',
            style: TextStyle(color: Color(0xffffffff)),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                keyboardType: TextInputType.name,
                cursorColor: const Color(0xffffffff),
                style: const TextStyle(color: Color(0xffffffff)),
                decoration: const InputDecoration(
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(25)),
                        borderSide: BorderSide(color: Color(0xffffffff))),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(25)),
                        borderSide: BorderSide(color: Color(0xffffffff))),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(25))),
                    labelText: 'Child Name',
                    labelStyle: TextStyle(color: Color(0xffffffff))),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: ageController,
                keyboardType: TextInputType.number,
                cursorColor: const Color(0xffffffff),
                style: const TextStyle(color: Color(0xffffffff)),
                decoration: const InputDecoration(
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(25)),
                        borderSide: BorderSide(color: Color(0xffffffff))),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(25)),
                        borderSide: BorderSide(color: Color(0xffffffff))),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(25))),
                    labelText: 'Child Age',
                    labelStyle: TextStyle(color: Color(0xffffffff))),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: const Color(0xffffffff),
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(color: Colors.redAccent),
                    ),
                  ),
                  const SizedBox(width: 12),
                  TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: const Color(0xffffffff),
                    ),
                    onPressed: () async {
                      await saveChildData();
                    },
                    child: const Text(
                      'OK',
                      style: TextStyle(color: Colors.green),
                    ),
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }

  @override
  void onClose() {
    nameController.dispose();
    ageController.dispose();
    super.onClose();
  }
}
