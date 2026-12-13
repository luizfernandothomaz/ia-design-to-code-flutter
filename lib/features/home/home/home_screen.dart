import 'package:flutter/material.dart';

import '../../../design_system/components/app_layout/app_layout.dart';
import '../../../design_system/components/app_avatar/app_avatar.dart';
import '../../../design_system/components/app_button/app_button.dart';
import '../../../design_system/components/app_footer/app_footer.dart';
import '../../../design_system/components/app_icon_button/app_icon_button.dart';
import '../../../design_system/components/app_link/app_link.dart';
import '../../../design_system/components/app_search_field/app_search_field.dart';
import '../../../design_system/components/app_top_bar/app_top_bar.dart';
import '../../../design_system/components/car_card/car_card.dart';
import '../../../design_system/components/promo_banner/promo_banner.dart';
import '../../../design_system/components/rental_picker_bar/rental_picker_bar.dart';
import '../../../design_system/components/rental_picker_panel/rental_picker_panel.dart';
import '../../../design_system/tokens/app_tokens.dart';
import 'home_mock.dart';

/// Home web (1440). Recebe os dados por parâmetro (mock nesta fase).
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.data,
    this.onLogo,
    this.onOpenCar,
    this.onOpenCategory,
  });

  /// Toque no logo (Home).
  final VoidCallback? onLogo;

  /// "Rent Now" de um card: id do carro (Detail).
  final ValueChanged<String>? onOpenCar;

  /// "View All", "Show more car" e banners (Category).
  final VoidCallback? onOpenCategory;

  final HomeData data;

  static const columns = 4;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

enum _RentalMode { pickUp, dropOff }

class _HomeScreenState extends State<HomeScreen> {
  late final Map<String, bool> _favorites = {
    for (final car in [
      ...widget.data.popularCars,
      ...widget.data.recommendedCars,
    ])
      car.id: car.isFavorite,
  };

  HomeData get data => widget.data;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: AppMinWidth(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _topBar(),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.pageMargin,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: AppSizes.pageSectionGap),
                    _banners(),
                    const SizedBox(height: AppSizes.pageSectionGap),
                    _pickers(),
                    const SizedBox(height: AppSizes.pageTitleGapBefore),
                    _sectionTitle(
                      data.popularTitle,
                      trailing: AppLink(
                        key: const Key('home-view-all'),
                        label: data.viewAllLabel,
                        onTap: () => widget.onOpenCategory?.call(),
                      ),
                    ),
                    const SizedBox(height: AppSizes.pageTitleGapAfter),
                    _grid(data.popularCars),
                    const SizedBox(height: AppSizes.pageTitleGapBefore),
                    _sectionTitle(data.recommendationTitle),
                    const SizedBox(height: AppSizes.pageTitleGapAfter),
                    _grid(data.recommendedCars),
                    const SizedBox(height: AppSizes.pageFooterGap),
                    _showMore(),
                    const SizedBox(height: AppSizes.pageFooterGap),
                  ],
                ),
              ),
              AppFooter(
                description: data.footerDescription,
                columns: [
                  for (final column in data.footerColumns)
                    AppFooterColumn(
                      title: column.title,
                      links: [
                        for (final link in column.links)
                          AppFooterLink(link, onTap: () {}), // interacao-pendente (manifesto)
                      ],
                    ),
                ],
                copyright: data.copyright,
                legalLinks: [
                  for (final link in data.legalLinks)
                    AppFooterLink(link, onTap: () {}), // interacao-pendente (manifesto)
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _topBar() => AppTopBar(
    onLogoTap: widget.onLogo,
    search: AppSearchField(
      key: const Key('home-search'),
      hint: data.searchHint,
      onFilter: () {}, // interacao-pendente (manifesto)
    ),
    actions: [
      AppIconButton(
        key: const Key('home-favorites'),
        icon: AppIcons.heartBold,
        semanticLabel: 'Favorites',
        onPressed: () {}, // interacao-pendente (manifesto)
      ),
      AppIconButton(
        key: const Key('home-notifications'),
        icon: AppIcons.notificationBold,
        semanticLabel: 'Notifications',
        showBadge: true,
        onPressed: () {}, // interacao-pendente (manifesto)
      ),
      AppIconButton(
        key: const Key('home-settings'),
        icon: AppIcons.setting2Bold,
        semanticLabel: 'Settings',
        onPressed: () {}, // interacao-pendente (manifesto)
      ),
      AppAvatar(
        key: const Key('home-profile'),
        image: data.avatar,
        semanticLabel: 'Profile',
        onTap: () {}, // interacao-pendente (manifesto)
      ),
    ],
  );

  // Sem IntrinsicHeight: a imagem mede a altura proporcional à largura toda.
  // As duas fotos têm a mesma altura, então os banners ficam iguais.
  Widget _banners() => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      for (var i = 0; i < data.banners.length; i++) ...[
        if (i > 0) const SizedBox(width: AppSizes.pageGridGap),
        Expanded(
          child: PromoBanner(
            key: Key('home-banner-$i'),
            title: data.banners[i].title,
            text: data.banners[i].text,
            actionLabel: data.banners[i].actionLabel,
            onAction: () => widget.onOpenCategory?.call(),
            image: Image(image: data.banners[i].image),
            tone: i.isEven ? PromoBannerTone.info : PromoBannerTone.primary,
          ),
        ),
      ],
    ],
  );

  Widget _picker(_RentalMode mode) => RentalPickerPanel(
    key: Key('home-picker-${mode.name}'),
    label: mode == _RentalMode.pickUp ? data.pickUpLabel : data.dropOffLabel,
    tone: mode == _RentalMode.pickUp ? AppRadioTone.primary : AppRadioTone.info,
    selected: true,
    onSelected: () {}, // interacao-pendente (manifesto)
    fields: [
      for (final field in data.pickerFields)
        RentalPickerField(label: field.label, hint: field.hint, onTap: () {}), // interacao-pendente (manifesto)
    ],
  );

  Widget _pickers() => RentalPickerBar(
    pickUp: _picker(_RentalMode.pickUp),
    dropOff: _picker(_RentalMode.dropOff),
    swapKey: const Key('home-swap'),
    onSwap: () {}, // interacao-pendente (manifesto)
  );

  Widget _sectionTitle(String title, {Widget? trailing}) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppSizes.pageTitleInset),
    child: Row(
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              title,
              style: AppTextStyles.body.semibold.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ),
        ?trailing,
      ],
    ),
  );

  Widget _grid(List<HomeCar> cars) => AppResponsiveGrid(
    maxColumns: HomeScreen.columns,
    gap: AppSizes.pageGridGap,
    children: [for (final car in cars) _card(car)],
  );

  Widget _card(HomeCar car) => CarCard(
    key: Key('home-car-${car.id}'),
    name: car.name,
    type: car.type,
    image: Image(image: car.image),
    specs: [
      CarSpec(AppIcons.gasStationBold, car.fuel),
      // Volante ainda não existe na biblioteca: setting-2 no lugar.
      CarSpec(AppIcons.setting2Bold, car.transmission),
      CarSpec(AppIcons.profile2UserBold, car.capacity),
    ],
    price: car.price,
    period: data.period,
    oldPrice: car.oldPrice,
    isFavorite: _favorites[car.id]!,
    onFavoriteChanged: (v) => setState(() => _favorites[car.id] = v),
    actionLabel: data.rentLabel,
    onAction: () => widget.onOpenCar?.call(car.id),
  );

  Widget _showMore() => Row(
    children: [
      const Spacer(),
      AppButton(
        key: const Key('home-show-more'),
        label: data.showMoreLabel,
        size: AppButtonSize.card,
        onPressed: () => widget.onOpenCategory?.call(),
      ),
      Expanded(
        child: Align(
          alignment: Alignment.centerRight,
          child: Text(
            data.totalCarsLabel,
            style: AppTextStyles.bodySmall.medium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ),
      ),
    ],
  );
}
