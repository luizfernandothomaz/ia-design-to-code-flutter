import 'package:flutter/widgets.dart';

// Dados mockados da Payment web (design/telas/car-rent-web/HF - Payment  Car Rent.png).
// Foto do carro, avatar e logos das bandeiras são recortes provisórios do PNG 2x,
// até o designer exportar os assets.

const _imageScale = 2.0;

ImageProvider _mockImage(String name) =>
    ExactAssetImage('assets/mock/payment/$name.png', scale: _imageScale);

class PaymentField {
  const PaymentField(this.label, this.hint);

  final String label;
  final String hint;
}

class PaymentSection {
  const PaymentSection(this.title, this.subtitle, this.step);

  final String title;
  final String subtitle;
  final String step;
}

enum PaymentMethod { creditCard, payPal, bitcoin }

class PaymentMethodOption {
  const PaymentMethodOption(this.method, this.label, this.logo);

  final PaymentMethod method;
  final String label;
  final ImageProvider logo;
}

class PaymentFooterColumn {
  const PaymentFooterColumn(this.title, this.links);

  final String title;
  final List<String> links;
}

class PaymentData {
  const PaymentData({
    required this.avatar,
    required this.billing,
    required this.billingFields,
    required this.rental,
    required this.pickUpLabel,
    required this.dropOffLabel,
    required this.rentalFields,
    required this.payment,
    required this.methods,
    required this.selectedMethod,
    required this.cardFields,
    required this.confirmation,
    required this.agreements,
    required this.rentLabel,
    required this.safeTitle,
    required this.safeText,
    required this.summaryTitle,
    required this.summarySubtitle,
    required this.carPhoto,
    required this.carName,
    required this.rating,
    required this.reviewsLabel,
    required this.priceRows,
    required this.promoHint,
    required this.promoAction,
    required this.totalLabel,
    required this.totalCaption,
    required this.total,
    required this.footerDescription,
    required this.footerColumns,
    required this.copyright,
    required this.legalLinks,
  });

  final ImageProvider avatar;
  final PaymentSection billing;

  /// Name, Phone Number, Address, Town / City (2 por linha).
  final List<PaymentField> billingFields;
  final PaymentSection rental;
  final String pickUpLabel;
  final String dropOffLabel;

  /// Locations, Date, Time (iguais para Pick-Up e Drop-Off).
  final List<PaymentField> rentalFields;
  final PaymentSection payment;
  final List<PaymentMethodOption> methods;
  final PaymentMethod selectedMethod;

  /// Card Number, Expration Date, Card Holder, CVC (2 por linha).
  final List<PaymentField> cardFields;
  final PaymentSection confirmation;
  final List<String> agreements;
  final String rentLabel;
  final String safeTitle;
  final String safeText;
  final String summaryTitle;
  final String summarySubtitle;
  final ImageProvider carPhoto;
  final String carName;
  final int rating;
  final String reviewsLabel;

  /// (rótulo, valor): Subtotal, Tax.
  final List<(String, String)> priceRows;
  final String promoHint;
  final String promoAction;
  final String totalLabel;
  final String totalCaption;
  final String total;
  final String footerDescription;
  final List<PaymentFooterColumn> footerColumns;
  final String copyright;
  final List<String> legalLinks;
}

/// Estado padrão: igual à imagem (Credit Card escolhido, nada preenchido).
final paymentMock = PaymentData(
  avatar: _mockImage('avatar'),
  billing: const PaymentSection(
    'Billing Info',
    'Please enter your billing info',
    'Step 1 of 4',
  ),
  billingFields: const [
    PaymentField('Name', 'Your name'),
    PaymentField('Phone Number', 'Phone number'),
    PaymentField('Address', 'Address'),
    PaymentField('Town / City', 'Town or city'),
  ],
  rental: const PaymentSection(
    'Rental Info',
    'Please select your rental date',
    'Step 2 of 4',
  ),
  pickUpLabel: 'Pick - Up',
  dropOffLabel: 'Drop - Off',
  rentalFields: const [
    PaymentField('Locations', 'Select your city'),
    PaymentField('Date', 'Select your date'),
    PaymentField('Time', 'Select your time'),
  ],
  payment: const PaymentSection(
    'Payment Method',
    'Please enter your payment method',
    'Step 3 of 4',
  ),
  methods: [
    PaymentMethodOption(
      PaymentMethod.creditCard,
      'Credit Card',
      _mockImage('logo_cards'),
    ),
    PaymentMethodOption(
      PaymentMethod.payPal,
      'PayPal',
      _mockImage('logo_paypal'),
    ),
    PaymentMethodOption(
      PaymentMethod.bitcoin,
      'Bitcoin',
      _mockImage('logo_bitcoin'),
    ),
  ],
  selectedMethod: PaymentMethod.creditCard,
  cardFields: const [
    PaymentField('Card Number', 'Card number'),
    PaymentField('Expration Date', 'DD / MM / YY'),
    PaymentField('Card Holder', 'Card holder'),
    PaymentField('CVC', 'CVC'),
  ],
  confirmation: const PaymentSection(
    'Confirmation',
    'We are getting to the end. Just few clicks and your rental is ready!',
    'Step 4 of 4',
  ),
  agreements: const [
    'I agree with sending an Marketing and newsletter emails. No spam, promissed!',
    'I agree with our terms and conditions and privacy policy.',
  ],
  rentLabel: 'Rent Now',
  safeTitle: 'All your data are safe',
  safeText:
      'We are using the most advanced security to provide you the best experience ever.',
  summaryTitle: 'Rental Summary',
  summarySubtitle:
      'Prices may change depending on the length of the rental and the price of your rental car.',
  carPhoto: _mockImage('car'),
  carName: 'Nissan GT - R',
  rating: 4,
  reviewsLabel: '440+ Reviewer',
  priceRows: const [('Subtotal', r'$80.00'), ('Tax', r'$0')],
  promoHint: 'Apply promo code',
  promoAction: 'Apply now',
  totalLabel: 'Total Rental Price',
  totalCaption: 'Overall price and includes rental discount',
  total: r'$80.00',
  footerDescription:
      'Our vision is to provide convenience\nand help increase your sales business.',
  footerColumns: const [
    PaymentFooterColumn('About', [
      'How it works',
      'Featured',
      'Partnership',
      'Bussiness Relation',
    ]),
    PaymentFooterColumn('Community', [
      'Events',
      'Blog',
      'Podcast',
      'Invite a friend',
    ]),
    PaymentFooterColumn('Socials', [
      'Discord',
      'Instagram',
      'Twitter',
      'Facebook',
    ]),
  ],
  copyright: '©2022 MORENT. All rights reserved',
  legalLinks: const ['Privacy & Policy', 'Terms & Condition'],
);
