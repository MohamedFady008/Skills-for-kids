import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../componants/cardchiled.dart';
import '../exams/exams.dart';
import 'child_data_controller.dart';

class ChildData extends StatelessWidget {
  const ChildData({super.key});

  @override
  Widget build(BuildContext context) {
    final ChildDataController controller = Get.put(ChildDataController());

    return Scaffold(
      body: Container(
        color: const Color(0xff0a1d26),
        child: Column(
          children: [
            Expanded(
              child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: controller.kidsCollection.snapshots(),
                builder: (BuildContext context,
                    AsyncSnapshot<QuerySnapshot<Map<String, dynamic>>>
                        snapshot) {
                  if (snapshot.hasError) {
                    return const Center(
                      child: Text(
                        'Something went wrong',
                        style: TextStyle(
                          color: Color(0xffffffff),
                          fontSize: 30,
                        ),
                      ),
                    );
                  }

                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child:
                          CircularProgressIndicator(color: Color(0xff2c799e)),
                    );
                  }

                  final documents = snapshot.data!.docs;
                  return GridView.builder(
                    shrinkWrap: true,
                    itemCount: documents.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, // Adjust grid column count as needed
                    ),
                    itemBuilder: (BuildContext context, int index) {
                      final document = documents[index];
                      return ChildCard(
                        onPressed: () {
                          Get.to(() => Exams(
                                age: document['age'],
                                childId: document.id,
                                childName: document['name'],
                              ));
                        },
                        text1: document['name'],
                        text2: document['age'].toString(),
                      );
                    },
                  );
                },
              ),
            ),
            TextButton(
              onPressed: () {
                controller.addChild(context);
              },
              child: Container(
                height: MediaQuery.of(context).size.width * 0.15,
                width: MediaQuery.of(context).size.width * 0.5,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: const Color(0xff2c799e),
                ),
                child: const Center(
                  child: Text(
                    'Add child',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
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
