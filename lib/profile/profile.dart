import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'profile_controller.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileController controller = Get.put(ProfileController());
    return Scaffold(
      backgroundColor: const Color(0xff0a1d26),
      appBar: AppBar(
        backgroundColor: const Color(0xff2c799e),
        title: const Text('Profile',
            style: TextStyle(fontSize: 25, color: Color(0xffffffff))),
        centerTitle: true,
        leading: const BackButton(color: Color(0xffffffff)),
      ),
      body: Column(
        children: [
          const SizedBox(height: 15),
          GestureDetector(
            onTap: controller.pickImage,
            child: Obx(() {
              return CircleAvatar(
                radius: 65,
                backgroundColor: const Color(0xff2c799e),
                child: controller.profileImageUrl.isNotEmpty
                    ? CachedNetworkImage(
                        imageUrl: controller.profileImageUrl.value,
                        imageBuilder: (context, imageProvider) => CircleAvatar(
                          radius: 65,
                          backgroundImage: imageProvider,
                        ),
                        placeholder: (context, url) =>
                            const CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 0.5,
                        ),
                        errorWidget: (context, url, error) => const Icon(
                          Icons.error,
                          color: Colors.red,
                        ),
                      )
                    : const Icon(Icons.camera_alt,
                        size: 50, color: Color(0xffffffff)),
              );
            }),
          ),
          SizedBox(
            child: Card(
              color: const Color(0xff2c799e),
              margin: const EdgeInsets.only(
                  top: 20, right: 15, left: 15, bottom: 5),
              shape: const ContinuousRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Obx(() {
                    return AutoSizeText(
                      '  Name: ${controller.userName.value}',
                      style: const TextStyle(
                          fontSize: 18, color: Color(0xffffffff)),
                    );
                  }),
                  IconButton(
                    onPressed: () =>
                        controller.editField(TextEditingController(), 'Name'),
                    icon: const Icon(Icons.edit, color: Color(0xffffffff)),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            child: Card(
              color: const Color(0xff2c799e),
              margin: const EdgeInsets.only(
                  bottom: 30, right: 15, left: 15, top: 10),
              shape: const ContinuousRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Obx(() {
                    return AutoSizeText(
                      '  City: ${controller.userCity.value}',
                      style: const TextStyle(
                          fontSize: 18, color: Color(0xffffffff)),
                    );
                  }),
                  IconButton(
                    onPressed: () =>
                        controller.editField(TextEditingController(), 'City'),
                    icon: const Icon(Icons.edit, color: Color(0xffffffff)),
                  ),
                ],
              ),
            ),
          ),
          ElevatedButton(
            onPressed: controller.updateFirestore,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xff2c799e),
              fixedSize: const Size(200, 50),
              shape: ContinuousRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const AutoSizeText(
              'Update',
              style: TextStyle(fontSize: 22, color: Color(0xffffffff)),
            ),
          ),
        ],
      ),
    );
  }
}
