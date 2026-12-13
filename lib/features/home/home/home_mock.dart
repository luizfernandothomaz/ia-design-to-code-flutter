import 'package:flutter/widgets.dart';

// Dados mockados da Home web (design/telas/car-rent-web/HF - Home Car Rent.png).
// As imagens são recortes provisórios do PNG 2x, até o designer exportar os assets.

const _imageScale = 2.0;

ImageProvider _mockImage(String name) =>
    ExactAssetImage('assets/mock/home/$name.png', scale: _imageScale);

class HomeBanner {
  const HomeBanner({
    required this.title,
    required this.text,
    required this.actionLabel,
    required this.image,
  });

  final String title;
  final String text;
  final String actionLabel;
  final ImageProvider image;
}

class HomeCar {
  const HomeCar({
    required this.id,
    required this.name,
    required this.type,
    required this.image,
    required this.fuel,
    required this.transmission,
    required this.capacity,
    required this.price,
    this.oldPrice,
    this.isFavorite = false,
  });

  final String id;
  final String name;
  final String type;
  final ImageProvider image;
  final String fuel;
  final String transmission;
  final String capacity;
  final String price;
  final String? oldPrice;
  final bool isFavorite;
}

class HomePickerField {
  const HomePickerField(this.label, this.hint);

  final String label;
  final String hint;
}

class HomeFooterColumn {
  const HomeFooterColumn(this.title, this.links);

  final String title;
  final List<String> links;
}

class HomeData {
  const HomeData({
    required this.searchHint,
    required this.avatar,
    required this.banners,
    required this.pickUpLabel,
    required this.dropOffLabel,
    required this.pickerFields,
    required this.popularTitle,
    required this.viewAllLabel,
    required this.popularCars,
    required this.recommendationTitle,
    required this.recommendedCars,
    required this.period,
    required this.rentLabel,
    required this.showMoreLabel,
    required this.totalCarsLabel,
    required this.footerDescription,
    required this.footerColumns,
    required this.copyright,
    required this.legalLinks,
  });

  final String searchHint;
  final ImageProvider avatar;
  final List<HomeBanner> banners;
  final String pickUpLabel;
  final String dropOffLabel;
  final List<HomePickerField> pickerFields;
  final String popularTitle;
  final String viewAllLabel;
  final List<HomeCar> popularCars;
  final String recommendationTitle;
  final List<HomeCar> recommendedCars;
  final String period;
  final String rentLabel;
  final String showMoreLabel;
  final String totalCarsLabel;
  final String footerDescription;
  final List<HomeFooterColumn> footerColumns;
  final String copyright;
  final List<String> legalLinks;
}

HomeCar _car(
  int n,
  String name,
  String type,
  String fuel,
  String capacity,
  String price, {
  String? oldPrice,
  bool favorite = false,
}) => HomeCar(
  id: 'car-$n',
  name: name,
  type: type,
  image: _mockImage('car_${n.toString().padLeft(2, '0')}'),
  fuel: fuel,
  transmission: 'Manual',
  capacity: capacity,
  price: price,
  oldPrice: oldPrice,
  isFavorite: favorite,
);

/// Estado padrão: igual à imagem.
final homeMock = HomeData(
  searchHint: 'Search something here',
  avatar: _mockImage('avatar'),
  banners: [
    HomeBanner(
      title: 'The Best Platform\nfor Car Rental',
      text:
          'Ease of doing a car rental safely and\nreliably. Of course at a low price.',
      actionLabel: 'Rental Car',
      image: _mockImage('banner_koenigsegg'),
    ),
    HomeBanner(
      title: 'Easy way to rent a\ncar at a low price',
      text:
          'Providing cheap car rental services\nand safe and comfortable facilities.',
      actionLabel: 'Rental Car',
      image: _mockImage('banner_nissan_gtr'),
    ),
  ],
  pickUpLabel: 'Pick - Up',
  dropOffLabel: 'Drop - Off',
  pickerFields: const [
    HomePickerField('Locations', 'Select your city'),
    HomePickerField('Date', 'Select your date'),
    HomePickerField('Time', 'Select your time'),
  ],
  popularTitle: 'Popular Car',
  viewAllLabel: 'View All',
  popularCars: [
    _car(
      1,
      'Koenigsegg',
      'Sport',
      '90L',
      '2 People',
      r'$99.00',
      favorite: true,
    ),
    _car(
      2,
      'Nissan GT - R',
      'Sport',
      '80L',
      '2 People',
      r'$80.00',
      oldPrice: r'$100.00',
    ),
    _car(
      3,
      'Rolls - Royce',
      'Sedan',
      '70L',
      '4 People',
      r'$96.00',
      favorite: true,
    ),
    _car(
      4,
      'Nissan GT - R',
      'Sport',
      '80L',
      '2 People',
      r'$80.00',
      oldPrice: r'$100.00',
    ),
  ],
  recommendationTitle: 'Recomendation Car',
  recommendedCars: [
    _car(
      5,
      'All New Rush',
      'SUV',
      '70L',
      '6 People',
      r'$72.00',
      oldPrice: r'$80.00',
    ),
    _car(6, 'CR - V', 'SUV', '80L', '6 People', r'$80.00', favorite: true),
    _car(7, 'All New Terios', 'SUV', '90L', '6 People', r'$74.00'),
    _car(8, 'CR - V', 'SUV', '80L', '6 People', r'$80.00', favorite: true),
    _car(
      9,
      'MG ZX Exclusice',
      'Hatchback',
      '70L',
      '4 People',
      r'$76.00',
      oldPrice: r'$80.00',
      favorite: true,
    ),
    _car(10, 'New MG ZS', 'SUV', '80L', '6 People', r'$80.00'),
    _car(
      11,
      'MG ZX Excite',
      'Hatchback',
      '90L',
      '4 People',
      r'$74.00',
      favorite: true,
    ),
    _car(12, 'New MG ZS', 'SUV', '80L', '6 People', r'$80.00'),
  ],
  period: 'day',
  rentLabel: 'Rent Now',
  showMoreLabel: 'Show more car',
  totalCarsLabel: '120 Car',
  footerDescription:
      'Our vision is to provide convenience\nand help increase your sales business.',
  footerColumns: const [
    HomeFooterColumn('About', [
      'How it works',
      'Featured',
      'Partnership',
      'Bussiness Relation',
    ]),
    HomeFooterColumn('Community', [
      'Events',
      'Blog',
      'Podcast',
      'Invite a friend',
    ]),
    HomeFooterColumn('Socials', [
      'Discord',
      'Instagram',
      'Twitter',
      'Facebook',
    ]),
  ],
  copyright: '©2022 MORENT. All rights reserved',
  legalLinks: const ['Privacy & Policy', 'Terms & Condition'],
);
