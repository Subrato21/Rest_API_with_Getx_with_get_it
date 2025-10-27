import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_it_getx_rest_api/controller/post_controller.dart';

class PostListScreen extends StatelessWidget {
  final PostController controller = Get.put(PostController());

  PostListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Rest API with GetX, Using get_it'),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.isNotEmpty) {
          return Center(child: Text('Error: ${controller.errorMessage.value}'));
        }

        if (controller.posts.isEmpty) {
          return Center(child: Text('No posts found'));
        }

        return ListView.builder(
          itemCount: controller.posts.length,
          itemBuilder: (_, index) {
            final post = controller.posts[index];
            return ListTile(title: Text(post.title), subtitle: Text(post.body));
          },
        );
      }),
    );
  }
}
