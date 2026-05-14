import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'apod_model.dart';
import 'apod_provider.dart';

class ApodController extends GetxController {
  final ApodProvider provider = ApodProvider();
  
  var isLoading = false.obs;
  var apodData = Rxn<ApodModel>();
  var selectedDate = DateTime.now().obs;

  @override
  void onInit() {
    super.onInit();
    fetchApod();
  }

  void fetchApod() async {
    try {
      isLoading(true);
      String dateStr = DateFormat('yyyy-MM-dd').format(selectedDate.value);
      print('Controller: Fetching data for date $dateStr');
      var result = await provider.fetchApod(dateStr);
      print('Controller: Data fetched. Image URL: ${result?.url}');
      apodData.value = result;
      print('Controller: Data fetched successfully for ${result?.title}');
    } catch (e) {
      print('Controller Error: $e');
      Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading(false);
    }
  }

  void updateDate(DateTime date) {
    print('Controller: Updating date to $date');
    selectedDate.value = date;
    fetchApod();
  }
}
