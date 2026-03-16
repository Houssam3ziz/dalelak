abstract class ReviewsRepository {
  Future<void> submitReview(String placeId, double rating, String? comment);
}
