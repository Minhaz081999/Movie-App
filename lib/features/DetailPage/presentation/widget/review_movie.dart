import 'package:flutter/material.dart';
import '../../../../app/app_colors.dart';
import '../../../../shared/presentation/widget/app_circular_network_image.dart';
import '../../data/models/review_about_movie.dart';

class Review extends StatelessWidget {
  const Review({
    super.key,
    this.reviewData,
  });

  final MovieReviewModel? reviewData;

  @override
  Widget build(BuildContext context) {
    // যদি ডাটা না থাকে
    if (reviewData == null || reviewData!.results.isEmpty) {
      return const Center(
        child: Text(
          'No reviews yet',
          style: TextStyle(color: Colors.white70),
        ),
      );
    }

    return ListView.separated(
      separatorBuilder: (context, index) => const SizedBox(height: 25),
      itemCount: reviewData?.results.length ?? 3,
      // shrinkWrap: true, // এটি সরিয়ে দিন যদি আপনি নির্দিষ্ট হাইটের (SizedBox) ভেতরে স্ক্রল করতে চান
      physics: const BouncingScrollPhysics(), // স্মুথ স্ক্রলিংয়ের জন্য
      padding: const EdgeInsets.only(bottom: 20),
      itemBuilder: (context, index) {
        final review = reviewData!.results[index];

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // বাম পাশ: ছবি এবং রেটিং
            Column(
              children: [
                AppCircularNetworkImage(
                  imageUrl: review.authorDetails?.avatarUrl,
                  radius: 22,
                ),
                const SizedBox(height: 8),
                Text(
                  '${review.authorDetails?.rating ?? 0.0}',
                  style: const TextStyle(
                    color: AppColors.reviewRatingColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 16),
            // ডান পাশ: নাম এবং কমেন্ট
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    review.authorDetails?.username ?? 'Anonymous',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    review.content,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
