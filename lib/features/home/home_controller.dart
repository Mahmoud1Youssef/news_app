import 'package:material_ui/material_ui.dart';
import '../../core/datasource/remote_data/api_config.dart';
import '../../core/datasource/remote_data/api_service.dart';
import 'models/news_article_model.dart';

class HomeController with ChangeNotifier {
  HomeController() {
    getTopHeadline();
    getEverything();
  }

  List<NewsArticleModel> newsTopHeadlineList = [];
  List<NewsArticleModel> newsEverythingList = [];
  ApiService apiService = ApiService();
  bool topHeadlineLoading = true;
  bool everythingLoading = true;
  String? errorMessage;

  void getTopHeadline() async {
    try {
      Map<String, dynamic> result = await apiService.get(
        ApiConfig.topHeadlines,
        params: {"country": "us"},
      );

      newsTopHeadlineList = (result["articles"] as List)
          .map((e) => NewsArticleModel.fromJson(e))
          .toList();
      topHeadlineLoading = false;
      errorMessage = null;
    } catch (e) {
      topHeadlineLoading = false;
      errorMessage = e.toString();
    }
    notifyListeners();
  }

  void getEverything() async {
    try {
      Map<String, dynamic> result = await apiService.get(
        ApiConfig.everything,
        params: {"q": "software"},
      );

      newsEverythingList = (result["articles"] as List)
          .map((e) => NewsArticleModel.fromJson(e))
          .toList();
      everythingLoading = false;
      errorMessage = null;
    } catch (e) {
      everythingLoading = false;
      errorMessage = e.toString();
    }
    notifyListeners();
  }
}
