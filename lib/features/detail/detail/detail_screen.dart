import 'package:flutter/material.dart';

import '../../../design_system/components/app_layout/app_layout.dart';
import '../../../design_system/components/app_avatar/app_avatar.dart';
import '../../../design_system/components/app_footer/app_footer.dart';
import '../../../design_system/components/app_icon_button/app_icon_button.dart';
import '../../../design_system/components/app_link/app_link.dart';
import '../../../design_system/components/app_search_field/app_search_field.dart';
import '../../../design_system/components/app_slider/app_slider.dart';
import '../../../design_system/components/app_top_bar/app_top_bar.dart';
import '../../../design_system/components/car_card/car_card.dart';
import '../../../design_system/components/car_detail_panel/car_detail_panel.dart';
import '../../../design_system/components/car_gallery/car_gallery.dart';
import '../../../design_system/components/filter_sidebar/filter_sidebar.dart';
import '../../../design_system/components/promo_banner/promo_banner.dart';
import '../../../design_system/components/review_list/review_list.dart';
import '../../../design_system/tokens/app_tokens.dart';
import 'detail_mock.dart';

/// Detail web (1440): filtros à esquerda; galeria, painel do carro, reviews e
/// duas seções de cards. Recebe os dados por parâmetro (mock nesta fase).
class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.data,
    this.onLogo,
    this.onOpenCar,
    this.onOpenCategory,
    this.onRent,
  });

  /// Toque no logo (Home).
  final VoidCallback? onLogo;

  /// "Rent Now" de um card: id do carro (Detail).
  final ValueChanged<String>? onOpenCar;

  /// "View All", "Show more car" e banners (Category).
  final VoidCallback? onOpenCategory;

  /// "Rent Now" do painel (Payment).
  final VoidCallback? onRent;

  final DetailData data;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  DetailData get data => widget.data;

  late final Map<String, bool> _types = {
    for (final o in data.types) o.label: o.selected,
  };
  late final Map<String, bool> _capacities = {
    for (final o in data.capacities) o.label: o.selected,
  };
  late double _price = data.priceValue;
  int _photo = 0;
  late bool _favorite = data.isFavorite;
  late final Map<String, bool> _favorites = {
    for (final car in [...data.recentCars, ...data.recommendedCars])
      car.id: car.isFavorite,
  };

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
              FilterSidebarLayout(
                sidebar: _filters(),
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.categoryPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _hero(),
                      const SizedBox(height: AppSizes.detailSectionGap),
                      ReviewList(
                        key: const Key('detail-reviews'),
                        title: data.reviewsTitle,
                        count: data.reviewsCount,
                        showAllLabel: data.showAllLabel,
                        onShowAll: () {}, // interacao-pendente (manifesto)
                        reviews: [
                          for (final r in data.reviews)
                            ReviewItem(
                              avatar: r.avatar,
                              name: r.name,
                              role: r.role,
                              date: r.date,
                              rating: r.rating,
                              text: r.text,
                            ),
                        ],
                      ),
                      const SizedBox(height: AppSizes.detailTitleGapBefore),
                      _sectionTitle('recent', data.recentTitle),
                      const SizedBox(height: AppSizes.detailTitleGapAfter),
                      _grid(data.recentCars),
                      const SizedBox(height: AppSizes.detailTitleGapBefore),
                      _sectionTitle('recommendation', data.recommendationTitle),
                      const SizedBox(height: AppSizes.detailTitleGapAfter),
                      _grid(data.recommendedCars),
                    ],
                  ),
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
      key: const Key('detail-search'),
      hint: data.searchHint,
      onFilter: () {}, // interacao-pendente (manifesto)
    ),
    actions: [
      AppIconButton(
        key: const Key('detail-favorites'),
        icon: AppIcons.heartBold,
        semanticLabel: 'Favorites',
        onPressed: () {}, // interacao-pendente (manifesto)
      ),
      AppIconButton(
        key: const Key('detail-notifications'),
        icon: AppIcons.notificationBold,
        semanticLabel: 'Notifications',
        showBadge: true,
        onPressed: () {}, // interacao-pendente (manifesto)
      ),
      AppIconButton(
        key: const Key('detail-settings'),
        icon: AppIcons.setting2Bold,
        semanticLabel: 'Settings',
        onPressed: () {}, // interacao-pendente (manifesto)
      ),
      AppAvatar(
        key: const Key('detail-profile'),
        image: data.avatar,
        semanticLabel: 'Profile',
        onTap: () {}, // interacao-pendente (manifesto)
      ),
    ],
  );

  FilterSidebar _filters() => FilterSidebar(
    key: const Key('detail-filters'),
    groups: [
      _group('type', data.typeTitle, data.types, _types),
      _group('capacity', data.capacityTitle, data.capacities, _capacities),
      FilterGroup(
        title: data.priceTitle,
        children: [
          AppSlider(
            key: const Key('detail-price'),
            value: _price,
            min: data.priceMin,
            max: data.priceMax,
            semanticLabel: data.priceTitle,
            semanticFormatter: data.priceLabel,
            onChanged: (v) => setState(() => _price = v),
          ),
          Padding(
            padding: const EdgeInsets.only(top: AppSizes.filterValueGap),
            child: Text(
              data.priceLabel(_price),
              style: FilterOption.valueStyle,
            ),
          ),
        ],
      ),
    ],
  );

  FilterGroup _group(
    String id,
    String title,
    List<DetailFilterOption> options,
    Map<String, bool> state,
  ) => FilterGroup(
    title: title,
    children: [
      for (final o in options)
        FilterOption(
          key: Key('detail-$id-${o.label}'),
          label: o.label,
          count: o.count,
          value: state[o.label]!,
          onChanged: (v) => setState(() => state[o.label] = v),
        ),
    ],
  );

  /// Galeria e painel lado a lado; abaixo de [AppBreakpoints.wide],
  /// empilhados.
  Widget _hero() {
    final gallery = _gallery();
    final panel = _panel();
    if (!AppLayout.isWide(context)) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          gallery,
          const SizedBox(height: AppSizes.detailSectionGap),
          panel,
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: gallery),
        const SizedBox(width: AppSizes.detailSectionGap),
        Expanded(child: panel),
      ],
    );
  }

  Widget _gallery() => CarGallery(
    key: const Key('detail-gallery'),
    selectedIndex: _photo,
    onSelected: (i) => setState(() => _photo = i),
    items: [
      for (var i = 0; i < data.photos.length; i++)
        CarGalleryItem(
          semanticLabel: 'Photo ${i + 1}',
          main: i == 0
              ? PromoBanner(
                  title: data.bannerTitle,
                  text: data.bannerText,
                  image: Image(image: data.bannerImage),
                  tone: PromoBannerTone.primary,
                  expand: true,
                )
              : Image(image: data.photos[i], fit: BoxFit.cover),
          thumbnail: Image(image: data.photos[i], fit: BoxFit.cover),
        ),
    ],
  );

  Widget _panel() => SizedBox(
    height: CarGallery.height,
    child: CarDetailPanel(
      key: const Key('detail-panel'),
      name: data.carName,
      rating: data.rating,
      reviewsLabel: data.reviewsLabel,
      description: data.description,
      specs: [for (final s in data.specs) CarDetailSpec(s.label, s.value)],
      price: data.price,
      oldPrice: data.oldPrice,
      period: data.pricePeriod,
      isFavorite: _favorite,
      onFavoriteChanged: (v) => setState(() => _favorite = v),
      actionLabel: data.rentLabel,
      actionKey: const Key('detail-rent'),
      onAction: () => widget.onRent?.call(),
    ),
  );

  Widget _sectionTitle(String id, String title) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppSizes.detailTitleInset),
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
        AppLink(
          key: Key('detail-view-all-$id'),
          label: data.viewAllLabel,
          onTap: () => widget.onOpenCategory?.call(),
        ),
      ],
    ),
  );

  Widget _grid(List<DetailCar> cars) => AppResponsiveGrid(
    maxColumns: AppSizes.detailColumns,
    gap: AppSizes.categoryGridGap,
    children: [for (final car in cars) _card(car)],
  );

  Widget _card(DetailCar car) => CarCard(
    key: Key('detail-car-${car.id}'),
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
    period: data.cardPeriod,
    oldPrice: car.oldPrice,
    isFavorite: _favorites[car.id]!,
    onFavoriteChanged: (v) => setState(() => _favorites[car.id] = v),
    actionLabel: data.rentLabel,
    onAction: () => widget.onOpenCar?.call(car.id),
  );
}
