@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/car_gallery/car_gallery.dart';
import 'package:design_to_code/design_system/components/promo_banner/promo_banner.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';
import '../../../helpers/mock_images.dart';

void main() {
  testWidgets('car_gallery', (tester) async {
    await expectGolden(
      tester,
      name: 'car_gallery',
      width: 492 + 2 * AppSpacing.xl,
      background: AppColors.background,
      CarGallery(
        selectedIndex: 0,
        onSelected: (_) {},
        items: [
          const CarGalleryItem(
            semanticLabel: 'Photo 1',
            main: PromoBanner(
              title: 'Sports car with the best\ndesign and acceleration',
              text:
                  'Safety and comfort while driving a\nfuturistic and elegant sports car',
              image: Image(image: mockHeroCar),
              tone: PromoBannerTone.primary,
              expand: true,
            ),
            thumbnail: Image(image: mockThumb1, fit: BoxFit.cover),
          ),
          for (final t in [mockThumb2, mockThumb3])
            CarGalleryItem(
              semanticLabel: 'Photo',
              main: Image(image: t, fit: BoxFit.cover),
              thumbnail: Image(image: t, fit: BoxFit.cover),
            ),
        ],
      ),
    );
  });
}
