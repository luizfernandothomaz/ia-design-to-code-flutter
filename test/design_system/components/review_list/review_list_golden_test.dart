@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/review_list/review_list.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';
import '../../../helpers/mock_images.dart';

void main() {
  testWidgets('review_list', (tester) async {
    await expectGolden(
      tester,
      name: 'review_list',
      width: 1016 + 2 * AppSpacing.xl,
      background: AppColors.background,
      ReviewList(
        title: 'Reviews',
        count: 13,
        showAllLabel: 'Show All',
        onShowAll: () {},
        reviews: const [
          ReviewItem(
            avatar: mockReviewer1,
            name: 'Alex Stanton',
            role: 'CEO at Bukalapak',
            date: '21 July 2022',
            rating: 4,
            text:
                'We are very happy with the service from the MORENT App. Morent '
                'has a low price and also a large variety of cars with good and '
                'comfortable facilities.',
          ),
          ReviewItem(
            avatar: mockReviewer2,
            name: 'Skylar Dias',
            role: 'CEO at Amazon',
            date: '20 July 2022',
            rating: 5,
            text:
                'We are greatly helped by the services of the MORENT Application.',
          ),
        ],
      ),
    );
  });
}
