import 'package:flutter/widgets.dart';

// Dados mockados da Detail web (design/telas/car-rent-web/HF - Detail Car Rent.png).
// As imagens são recortes provisórios do PNG 2x, até o designer exportar os assets.

const _imageScale = 2.0;

ImageProvider _mockImage(String name) =>
    ExactAssetImage('assets/mock/detail/$name.png', scale: _imageScale);

class DetailFilterOption {
  const DetailFilterOption(this.label, this.count, {this.selected = false});

  final String label;
  final int count;
  final bool selected;
}

class DetailSpec {
  const DetailSpec(this.label, this.value);

  final String label;
  final String value;
}

class DetailReview {
  const DetailReview({
    required this.avatar,
    required this.name,
    required this.role,
    required this.date,
    required this.rating,
    required this.text,
  });

  final ImageProvider avatar;
  final String name;
  final String role;
  final String date;
  final int rating;
  final String text;
}

class DetailCar {
  const DetailCar({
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

class DetailFooterColumn {
  const DetailFooterColumn(this.title, this.links);

  final String title;
  final List<String> links;
}

class DetailData {
  const DetailData({
    required this.searchHint,
    required this.avatar,
    required this.typeTitle,
    required this.types,
    required this.capacityTitle,
    required this.capacities,
    required this.priceTitle,
    required this.priceMin,
    required this.priceMax,
    required this.priceValue,
    required this.priceLabel,
    required this.bannerTitle,
    required this.bannerText,
    required this.bannerImage,
    required this.photos,
    required this.carName,
    required this.rating,
    required this.reviewsLabel,
    required this.description,
    required this.specs,
    required this.price,
    required this.oldPrice,
    required this.pricePeriod,
    required this.isFavorite,
    required this.reviewsTitle,
    required this.reviewsCount,
    required this.reviews,
    required this.showAllLabel,
    required this.recentTitle,
    required this.recentCars,
    required this.recommendationTitle,
    required this.recommendedCars,
    required this.viewAllLabel,
    required this.cardPeriod,
    required this.rentLabel,
    required this.footerDescription,
    required this.footerColumns,
    required this.copyright,
    required this.legalLinks,
  });

  final String searchHint;
  final ImageProvider avatar;
  final String typeTitle;
  final List<DetailFilterOption> types;
  final String capacityTitle;
  final List<DetailFilterOption> capacities;
  final String priceTitle;
  final double priceMin;
  final double priceMax;
  final double priceValue;
  final String Function(double value) priceLabel;

  /// Primeira imagem da galeria: banner com o carro.
  final String bannerTitle;
  final String bannerText;
  final ImageProvider bannerImage;

  /// Miniaturas: [0] é a do banner; as outras são fotos.
  final List<ImageProvider> photos;
  final String carName;
  final int rating;
  final String reviewsLabel;
  final String description;
  final List<DetailSpec> specs;
  final String price;
  final String? oldPrice;
  final String pricePeriod;
  final bool isFavorite;
  final String reviewsTitle;
  final int reviewsCount;
  final List<DetailReview> reviews;
  final String showAllLabel;
  final String recentTitle;
  final List<DetailCar> recentCars;
  final String recommendationTitle;
  final List<DetailCar> recommendedCars;
  final String viewAllLabel;
  final String cardPeriod;
  final String rentLabel;
  final String footerDescription;
  final List<DetailFooterColumn> footerColumns;
  final String copyright;
  final List<String> legalLinks;
}

DetailCar _car(
  int n,
  String name,
  String type,
  String fuel,
  String capacity,
  String price, {
  String? oldPrice,
  bool favorite = false,
}) => DetailCar(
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

String _priceLabel(double value) => 'Max. \$${value.toStringAsFixed(2)}';

/// Estado padrão: igual à imagem. Limites do slider (0–130): suposição do mock,
/// como na Category.
final detailMock = DetailData(
  searchHint: 'Search something here',
  avatar: _mockImage('avatar'),
  typeTitle: 'Type',
  types: const [
    DetailFilterOption('Sport', 10, selected: true),
    DetailFilterOption('SUV', 12, selected: true),
    DetailFilterOption('MPV', 16),
    DetailFilterOption('Sedan', 20),
    DetailFilterOption('Coupe', 14),
    DetailFilterOption('Hatchback', 14),
  ],
  capacityTitle: 'Capacity',
  capacities: const [
    DetailFilterOption('2 Person', 10, selected: true),
    DetailFilterOption('4 Person', 14),
    DetailFilterOption('6 Person', 12),
    DetailFilterOption('8 or More', 16, selected: true),
  ],
  priceTitle: 'Price',
  priceMin: 0,
  priceMax: 130,
  priceValue: 100,
  priceLabel: _priceLabel,
  bannerTitle: 'Sports car with the best\ndesign and acceleration',
  bannerText:
      'Safety and comfort while driving a\nfuturistic and elegant sports car',
  bannerImage: _mockImage('hero_car'),
  photos: [_mockImage('thumb_1'), _mockImage('thumb_2'), _mockImage('thumb_3')],
  carName: 'Nissan GT - R',
  rating: 4,
  reviewsLabel: '440+ Reviewer',
  // Texto corrido: com a fonte ~4% mais larga, as quebras da imagem não cabem.
  description:
      'NISMO has become the embodiment of Nissan\'s outstanding performance, '
      'inspired by the most unforgiving proving ground, the "race track".',
  specs: const [
    DetailSpec('Type Car', 'Sport'),
    DetailSpec('Capacity', '2 Person'),
    DetailSpec('Steering', 'Manual'),
    DetailSpec('Gasoline', '70L'),
  ],
  price: r'$80.00',
  oldPrice: r'$100.00',
  pricePeriod: 'days',
  isFavorite: true,
  reviewsTitle: 'Reviews',
  reviewsCount: 13,
  reviews: [
    DetailReview(
      avatar: _mockImage('reviewer_1'),
      name: 'Alex Stanton',
      role: 'CEO at Bukalapak',
      date: '21 July 2022',
      rating: 4,
      text:
          'We are very happy with the service from the MORENT App. Morent has a '
          'low price and also a large variety of cars with good and comfortable '
          'facilities. In addition, the service provided by the officers is also '
          'very friendly and very polite.',
    ),
    DetailReview(
      avatar: _mockImage('reviewer_2'),
      name: 'Skylar Dias',
      role: 'CEO at Amazon',
      date: '20 July 2022',
      rating: 4,
      text:
          'We are greatly helped by the services of the MORENT Application. '
          'Morent has low prices and also a wide variety of cars with good and '
          'comfortable facilities. In addition, the service provided by the '
          'officers is also very friendly and very polite.',
    ),
  ],
  showAllLabel: 'Show All',
  recentTitle: 'Recent Car',
  recentCars: [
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
    _car(3, 'Rolls-Royce', 'Sport', '70L', '4 People', r'$96.00'),
  ],
  recommendationTitle: 'Recomendation Car',
  recommendedCars: [
    _car(
      4,
      'All New Rush',
      'SUV',
      '70L',
      '6 People',
      r'$72.00',
      oldPrice: r'$80.00',
    ),
    _car(5, 'CR - V', 'SUV', '80L', '6 People', r'$80.00', favorite: true),
    _car(6, 'All New Terios', 'SUV', '90L', '6 People', r'$74.00'),
  ],
  viewAllLabel: 'View All',
  cardPeriod: 'day',
  rentLabel: 'Rent Now',
  footerDescription:
      'Our vision is to provide convenience\nand help increase your sales business.',
  footerColumns: const [
    DetailFooterColumn('About', [
      'How it works',
      'Featured',
      'Partnership',
      'Bussiness Relation',
    ]),
    DetailFooterColumn('Community', [
      'Events',
      'Blog',
      'Podcast',
      'Invite a friend',
    ]),
    DetailFooterColumn('Socials', [
      'Discord',
      'Instagram',
      'Twitter',
      'Facebook',
    ]),
  ],
  copyright: '©2022 MORENT. All rights reserved',
  legalLinks: const ['Privacy & Policy', 'Terms & Condition'],
);
