import 'package:flutter/widgets.dart';

// Dados mockados da Category web (design/telas/car-rent-web/HF - Category Car Rent.png).
// As imagens são recortes provisórios do PNG 2x, até o designer exportar os assets.

const _imageScale = 2.0;

ImageProvider _mockImage(String name) =>
    ExactAssetImage('assets/mock/category/$name.png', scale: _imageScale);

class CategoryFilterOption {
  const CategoryFilterOption(this.label, this.count, {this.selected = false});

  final String label;
  final int count;
  final bool selected;
}

class CategoryCar {
  const CategoryCar({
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

class CategoryPickerField {
  const CategoryPickerField(this.label, this.hint);

  final String label;
  final String hint;
}

class CategoryFooterColumn {
  const CategoryFooterColumn(this.title, this.links);

  final String title;
  final List<String> links;
}

class CategoryData {
  const CategoryData({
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
    required this.pickUpLabel,
    required this.dropOffLabel,
    required this.pickerFields,
    required this.cars,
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
  final String typeTitle;
  final List<CategoryFilterOption> types;
  final String capacityTitle;
  final List<CategoryFilterOption> capacities;
  final String priceTitle;
  final double priceMin;
  final double priceMax;
  final double priceValue;

  /// Texto abaixo do slider ("Max. $100.00").
  final String Function(double value) priceLabel;
  final String pickUpLabel;
  final String dropOffLabel;
  final List<CategoryPickerField> pickerFields;
  final List<CategoryCar> cars;
  final String period;
  final String rentLabel;
  final String showMoreLabel;
  final String totalCarsLabel;
  final String footerDescription;
  final List<CategoryFooterColumn> footerColumns;
  final String copyright;
  final List<String> legalLinks;
}

CategoryCar _car(
  int n,
  String name,
  String type,
  String fuel,
  String capacity,
  String price, {
  String transmission = 'Manual',
  String? oldPrice,
  bool favorite = false,
}) => CategoryCar(
  id: 'car-$n',
  name: name,
  type: type,
  image: _mockImage('car_${n.toString().padLeft(2, '0')}'),
  fuel: fuel,
  transmission: transmission,
  capacity: capacity,
  price: price,
  oldPrice: oldPrice,
  isFavorite: favorite,
);

String _priceLabel(double value) => 'Max. \$${value.toStringAsFixed(2)}';

/// Estado padrão: igual à imagem (única imagem da tela; as 4 exportações são
/// o mesmo arquivo).
///
/// A imagem não mostra os limites do slider: 0–130 é suposição do mock, para o
/// polegar ficar na posição da imagem com o valor $100.00.
final categoryMock = CategoryData(
  searchHint: 'Search something here',
  avatar: _mockImage('avatar'),
  typeTitle: 'Type',
  types: const [
    CategoryFilterOption('Sport', 10, selected: true),
    CategoryFilterOption('SUV', 12, selected: true),
    CategoryFilterOption('MPV', 16),
    CategoryFilterOption('Sedan', 20),
    CategoryFilterOption('Coupe', 14),
    CategoryFilterOption('Hatchback', 14),
  ],
  capacityTitle: 'Capacity',
  capacities: const [
    CategoryFilterOption('2 Person', 10, selected: true),
    CategoryFilterOption('4 Person', 14),
    CategoryFilterOption('6 Person', 12),
    CategoryFilterOption('8 or More', 16, selected: true),
  ],
  priceTitle: 'Price',
  priceMin: 0,
  priceMax: 130,
  priceValue: 100,
  priceLabel: _priceLabel,
  pickUpLabel: 'Pick - Up',
  dropOffLabel: 'Drop - Off',
  pickerFields: const [
    CategoryPickerField('Locations', 'Select your city'),
    CategoryPickerField('Date', 'Select your date'),
    CategoryPickerField('Time', 'Select your time'),
  ],
  cars: [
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
    _car(
      7,
      'MG ZX Exclusice',
      'Hatchback',
      '70L',
      '4 People',
      r'$76.00',
      transmission: 'Electric',
      oldPrice: r'$80.00',
    ),
    _car(8, 'New MG ZS', 'SUV', '80L', '6 People', r'$80.00'),
    _car(
      9,
      'MG ZX Excite',
      'Hatchback',
      '90L',
      '4 People',
      r'$74.00',
      transmission: 'Electric',
      favorite: true,
    ),
  ],
  period: 'day',
  rentLabel: 'Rent Now',
  showMoreLabel: 'Show more car',
  totalCarsLabel: '120 Car',
  footerDescription:
      'Our vision is to provide convenience\nand help increase your sales business.',
  footerColumns: const [
    CategoryFooterColumn('About', [
      'How it works',
      'Featured',
      'Partnership',
      'Bussiness Relation',
    ]),
    CategoryFooterColumn('Community', [
      'Events',
      'Blog',
      'Podcast',
      'Invite a friend',
    ]),
    CategoryFooterColumn('Socials', [
      'Discord',
      'Instagram',
      'Twitter',
      'Facebook',
    ]),
  ],
  copyright: '©2022 MORENT. All rights reserved',
  legalLinks: const ['Privacy & Policy', 'Terms & Condition'],
);
