import 'package:flutter/material.dart';

import '../../../design_system/components/app_layout/app_layout.dart';
import '../../../design_system/components/app_avatar/app_avatar.dart';
import '../../../design_system/components/app_button/app_button.dart';
import '../../../design_system/components/app_footer/app_footer.dart';
import '../../../design_system/components/app_icon_button/app_icon_button.dart';
import '../../../design_system/components/app_search_field/app_search_field.dart';
import '../../../design_system/components/app_slider/app_slider.dart';
import '../../../design_system/components/app_top_bar/app_top_bar.dart';
import '../../../design_system/components/car_card/car_card.dart';
import '../../../design_system/components/filter_sidebar/filter_sidebar.dart';
import '../../../design_system/components/rental_picker_bar/rental_picker_bar.dart';
import '../../../design_system/components/rental_picker_panel/rental_picker_panel.dart';
import '../../../design_system/tokens/app_tokens.dart';
import 'category_mock.dart';

/// Category web (1440): filtros à esquerda e 3 cards por linha.
/// Recebe os dados por parâmetro (mock nesta fase).
class CategoryScreen extends StatefulWidget {
  const CategoryScreen({
    super.key,
    required this.data,
    this.onLogo,
    this.onOpenCar,
  });

  /// Toque no logo (Home).
  final VoidCallback? onLogo;

  /// "Rent Now" de um card: id do carro (Detail).
  final ValueChanged<String>? onOpenCar;

  final CategoryData data;

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

enum _RentalMode { pickUp, dropOff }

class _CategoryScreenState extends State<CategoryScreen> {
  CategoryData get data => widget.data;

  late final Map<String, bool> _types = {
    for (final o in data.types) o.label: o.selected,
  };
  late final Map<String, bool> _capacities = {
    for (final o in data.capacities) o.label: o.selected,
  };
  late double _price = data.priceValue;
  late final Map<String, bool> _favorites = {
    for (final car in data.cars) car.id: car.isFavorite,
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
                  padding: const EdgeInsets.fromLTRB(
                    AppSizes.categoryPadding,
                    AppSizes.categoryPadding,
                    AppSizes.categoryPadding,
                    AppSizes.categoryFooterGap,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _pickers(),
                      const SizedBox(height: AppSizes.categorySectionGap),
                      _grid(),
                      const SizedBox(height: AppSizes.categoryFooterGap),
                      _showMore(),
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
      key: const Key('category-search'),
      hint: data.searchHint,
      onFilter: () {}, // interacao-pendente (manifesto)
    ),
    actions: [
      AppIconButton(
        key: const Key('category-favorites'),
        icon: AppIcons.heartBold,
        semanticLabel: 'Favorites',
        onPressed: () {}, // interacao-pendente (manifesto)
      ),
      AppIconButton(
        key: const Key('category-notifications'),
        icon: AppIcons.notificationBold,
        semanticLabel: 'Notifications',
        showBadge: true,
        onPressed: () {}, // interacao-pendente (manifesto)
      ),
      AppIconButton(
        key: const Key('category-settings'),
        icon: AppIcons.setting2Bold,
        semanticLabel: 'Settings',
        onPressed: () {}, // interacao-pendente (manifesto)
      ),
      AppAvatar(
        key: const Key('category-profile'),
        image: data.avatar,
        semanticLabel: 'Profile',
        onTap: () {}, // interacao-pendente (manifesto)
      ),
    ],
  );

  FilterSidebar _filters() => FilterSidebar(
    key: const Key('category-filters'),
    groups: [
      _group('type', data.typeTitle, data.types, _types),
      _group('capacity', data.capacityTitle, data.capacities, _capacities),
      FilterGroup(
        title: data.priceTitle,
        children: [
          AppSlider(
            key: const Key('category-price'),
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
    List<CategoryFilterOption> options,
    Map<String, bool> state,
  ) => FilterGroup(
    title: title,
    children: [
      for (final o in options)
        FilterOption(
          key: Key('category-$id-${o.label}'),
          label: o.label,
          count: o.count,
          value: state[o.label]!,
          onChanged: (v) => setState(() => state[o.label] = v),
        ),
    ],
  );

  Widget _picker(_RentalMode mode) => RentalPickerPanel(
    key: Key('category-picker-${mode.name}'),
    label: mode == _RentalMode.pickUp ? data.pickUpLabel : data.dropOffLabel,
    tone: mode == _RentalMode.pickUp ? AppRadioTone.primary : AppRadioTone.info,
    size: RentalPickerPanelSize.narrow,
    selected: true,
    onSelected: () {}, // interacao-pendente (manifesto)
    fields: [
      for (final field in data.pickerFields)
        RentalPickerField(label: field.label, hint: field.hint, onTap: () {}), // interacao-pendente (manifesto)
    ],
  );

  Widget _pickers() => RentalPickerBar(
    layout: RentalPickerBarLayout.overlap,
    pickUp: _picker(_RentalMode.pickUp),
    dropOff: _picker(_RentalMode.dropOff),
    swapKey: const Key('category-swap'),
    onSwap: () {}, // interacao-pendente (manifesto)
  );

  Widget _grid() => AppResponsiveGrid(
    maxColumns: AppSizes.categoryColumns,
    gap: AppSizes.categoryGridGap,
    children: [for (final car in data.cars) _card(car)],
  );

  Widget _card(CategoryCar car) => CarCard(
    key: Key('category-car-${car.id}'),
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
        key: const Key('category-show-more'),
        label: data.showMoreLabel,
        size: AppButtonSize.card,
        onPressed: () {}, // interacao-pendente (manifesto)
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
