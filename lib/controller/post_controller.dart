import 'package:get/get.dart';
import 'package:get_it_getx_rest_api/di/injection.dart';
import 'package:get_it_getx_rest_api/models/post.dart';
import 'package:get_it_getx_rest_api/services/api_services.dart';

class PostController extends GetxController {
  final ApiServices _apiServices = getIt<ApiServices>();

  var posts = <Post>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    fetchPosts();
    super.onInit();
  }

  Future<void> fetchPosts() async {
    try {
      isLoading(true);
      errorMessage('');
      final result = await _apiServices.fetchPosts();
      posts.assignAll(result);
    } catch (e) {
      errorMessage(e.toString());
      // errorMessage.value = e.toString(); //alternative way
    } finally {
      isLoading(false);
      //isLoading.value = false;  //alternative way
    }
  }
}
