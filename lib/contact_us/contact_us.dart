import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../componants/cardcontact.dart';
import 'contact_controller.dart';

class ContactUs extends StatelessWidget {
  const ContactUs({super.key});

  @override
  Widget build(BuildContext context) {
    final ContactController contactController = Get.put(ContactController());

    return Scaffold(
      backgroundColor: const Color(0xff0a1d26),
      appBar: AppBar(
        title: const Text(
          'Contact',
          style: TextStyle(
            color: Color(0xffffffff),
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xff2c799e),
        leading: const BackButton(
          color: Color(0xffffffff),
        ),
      ),
      body: Obx(() {
        if (contactController.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xff2c799e)),
          );
        }

        if (contactController.errorMessage.isNotEmpty) {
          return Center(
            child: Text(contactController.errorMessage.value),
          );
        }

        return ListView.builder(
          itemCount: contactController.contacts.length,
          itemBuilder: (BuildContext context, int index) {
            final contact = contactController.contacts[index];
            return CardContact(
              name: contact['name'] ?? '',
              email: contact['email'] ?? '',
              phone: contact['phone']?.toString() ?? '',
            );
          },
        );
      }),
    );
  }
}
