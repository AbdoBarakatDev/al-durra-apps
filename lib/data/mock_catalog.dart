import 'package:flutter/material.dart';
import 'package:shared_al_durra/shared_al_durra.dart';

/// Categories available in the demo catalogue.
enum ProductCategory { phones, tablets, tvs, laptops, appliances, audio }

extension ProductCategoryInfo on ProductCategory {
  String label(DemoStrings s) {
    switch (this) {
      case ProductCategory.phones:
        return s.t('catPhones');
      case ProductCategory.tablets:
        return s.t('catTablets');
      case ProductCategory.tvs:
        return s.t('catTvs');
      case ProductCategory.laptops:
        return s.t('catLaptops');
      case ProductCategory.appliances:
        return s.t('catAppliances');
      case ProductCategory.audio:
        return s.t('catAudio');
    }
  }

  IconData get icon {
    switch (this) {
      case ProductCategory.phones:
        return Icons.smartphone;
      case ProductCategory.tablets:
        return Icons.tablet_mac;
      case ProductCategory.tvs:
        return Icons.tv;
      case ProductCategory.laptops:
        return Icons.laptop_mac;
      case ProductCategory.appliances:
        return Icons.kitchen;
      case ProductCategory.audio:
        return Icons.headphones;
    }
  }
}

@immutable
class Product {
  const Product({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.brand,
    required this.price,
    this.oldPrice,
    required this.rating,
    required this.reviews,
    required this.category,
    required this.color,
    this.isNew = false,
  });

  final String id;
  final String nameEn;
  final String nameAr;
  final String brand;
  final double price;
  final double? oldPrice;
  final double rating;
  final int reviews;
  final ProductCategory category;
  final Color color;
  final bool isNew;

  String name(bool isArabic) => isArabic ? nameAr : nameEn;

  bool get onSale => oldPrice != null;

  int get discountPercent {
    final old = oldPrice;
    if (old == null || old <= 0) return 0;
    return (((old - price) / old) * 100).round();
  }

  IconData get icon => category.icon;
}

/// 31 sample products spread across the six storefront categories.
const List<Product> kProducts = <Product>[
  // ------------------------------------------------------------------ phones (8)
  Product(
    id: 'p01',
    nameEn: 'iPhone 16 Pro Max',
    nameAr: 'آيفون 16 برو ماكس',
    brand: 'Apple',
    price: 89999,
    oldPrice: 94999,
    rating: 4.8,
    reviews: 214,
    category: ProductCategory.phones,
    color: Color(0xFF3A3A3C),
    isNew: true,
  ),
  Product(
    id: 'p02',
    nameEn: 'iPhone 16',
    nameAr: 'آيفون 16',
    brand: 'Apple',
    price: 64999,
    rating: 4.7,
    reviews: 187,
    category: ProductCategory.phones,
    color: Color(0xFF7C8FA6),
  ),
  Product(
    id: 'p03',
    nameEn: 'Samsung Galaxy S25 Ultra',
    nameAr: 'سامسونج جالاكسي S25 ألترا',
    brand: 'Samsung',
    price: 74999,
    oldPrice: 79999,
    rating: 4.7,
    reviews: 168,
    category: ProductCategory.phones,
    color: Color(0xFF4A4E69),
    isNew: true,
  ),
  Product(
    id: 'p04',
    nameEn: 'Samsung Galaxy A56',
    nameAr: 'سامسونج جالاكسي A56',
    brand: 'Samsung',
    price: 21999,
    rating: 4.4,
    reviews: 142,
    category: ProductCategory.phones,
    color: Color(0xFF9AA5B1),
  ),
  Product(
    id: 'p05',
    nameEn: 'Xiaomi 14T Pro',
    nameAr: 'شاومي 14T برو',
    brand: 'Xiaomi',
    price: 36999,
    oldPrice: 39999,
    rating: 4.5,
    reviews: 96,
    category: ProductCategory.phones,
    color: Color(0xFF2F3E46),
  ),
  Product(
    id: 'p06',
    nameEn: 'Xiaomi Redmi Note 14 Pro',
    nameAr: 'شاومي ريدمي نوت 14 برو',
    brand: 'Xiaomi',
    price: 14999,
    rating: 4.3,
    reviews: 311,
    category: ProductCategory.phones,
    color: Color(0xFF5C6B73),
  ),
  Product(
    id: 'p07',
    nameEn: 'Oppo Reno 12',
    nameAr: 'أوبو رينو 12',
    brand: 'Oppo',
    price: 24999,
    rating: 4.2,
    reviews: 74,
    category: ProductCategory.phones,
    color: Color(0xFFB5838D),
  ),
  Product(
    id: 'p08',
    nameEn: 'Honor X9c',
    nameAr: 'هونر X9c',
    brand: 'Honor',
    price: 12999,
    rating: 4.1,
    reviews: 58,
    category: ProductCategory.phones,
    color: Color(0xFF6D6875),
  ),

  // ----------------------------------------------------------------- tablets (5)
  Product(
    id: 'p09',
    nameEn: 'iPad Pro 13" (M4)',
    nameAr: 'آيباد برو 13 (M4)',
    brand: 'Apple',
    price: 54999,
    rating: 4.8,
    reviews: 91,
    category: ProductCategory.tablets,
    color: Color(0xFF4A4A4A),
    isNew: true,
  ),
  Product(
    id: 'p10',
    nameEn: 'iPad Air 11"',
    nameAr: 'آيباد إير 11',
    brand: 'Apple',
    price: 32999,
    oldPrice: 34999,
    rating: 4.7,
    reviews: 134,
    category: ProductCategory.tablets,
    color: Color(0xFF8FA3B8),
  ),
  Product(
    id: 'p11',
    nameEn: 'Samsung Galaxy Tab S10+',
    nameAr: 'سامسونج جالاكسي تاب S10+',
    brand: 'Samsung',
    price: 38999,
    rating: 4.6,
    reviews: 67,
    category: ProductCategory.tablets,
    color: Color(0xFF5E6472),
  ),
  Product(
    id: 'p12',
    nameEn: 'Xiaomi Pad 7',
    nameAr: 'شاومي باد 7',
    brand: 'Xiaomi',
    price: 18999,
    rating: 4.4,
    reviews: 52,
    category: ProductCategory.tablets,
    color: Color(0xFF6B9080),
  ),
  Product(
    id: 'p13',
    nameEn: 'Lenovo Tab Plus',
    nameAr: 'لينوفو تاب بلس',
    brand: 'Lenovo',
    price: 14999,
    rating: 4.2,
    reviews: 39,
    category: ProductCategory.tablets,
    color: Color(0xFF8A817C),
  ),

  // --------------------------------------------------------------------- TVs (5)
  Product(
    id: 'p14',
    nameEn: 'Samsung 65" Neo QLED',
    nameAr: 'سامسونج 65 بوصة Neo QLED',
    brand: 'Samsung',
    price: 79999,
    oldPrice: 89999,
    rating: 4.8,
    reviews: 122,
    category: ProductCategory.tvs,
    color: Color(0xFF232946),
  ),
  Product(
    id: 'p15',
    nameEn: 'LG 55" OLED evo',
    nameAr: 'إل جي 55 بوصة OLED evo',
    brand: 'LG',
    price: 64999,
    rating: 4.8,
    reviews: 143,
    category: ProductCategory.tvs,
    color: Color(0xFF353535),
    isNew: true,
  ),
  Product(
    id: 'p16',
    nameEn: 'Sony 65" Bravia 7',
    nameAr: 'سوني 65 بوصة برافيا 7',
    brand: 'Sony',
    price: 74999,
    rating: 4.7,
    reviews: 88,
    category: ProductCategory.tvs,
    color: Color(0xFF2D3142),
  ),
  Product(
    id: 'p17',
    nameEn: 'Hisense 55" U7',
    nameAr: 'هايسنس 55 بوصة U7',
    brand: 'Hisense',
    price: 29999,
    oldPrice: 32999,
    rating: 4.4,
    reviews: 176,
    category: ProductCategory.tvs,
    color: Color(0xFF3C6E71),
  ),
  Product(
    id: 'p18',
    nameEn: 'TCL 43" QLED',
    nameAr: 'TCL 43 بوصة QLED',
    brand: 'TCL',
    price: 17999,
    rating: 4.2,
    reviews: 204,
    category: ProductCategory.tvs,
    color: Color(0xFF4F5D75),
  ),

  // ---------------------------------------------------------------- laptops (5)
  Product(
    id: 'p19',
    nameEn: 'MacBook Air 13" M3',
    nameAr: 'ماك بوك إير 13 M3',
    brand: 'Apple',
    price: 59999,
    rating: 4.8,
    reviews: 156,
    category: ProductCategory.laptops,
    color: Color(0xFF7E8A97),
  ),
  Product(
    id: 'p20',
    nameEn: 'MacBook Pro 14" M4',
    nameAr: 'ماك بوك برو 14 M4',
    brand: 'Apple',
    price: 109999,
    oldPrice: 114999,
    rating: 4.9,
    reviews: 73,
    category: ProductCategory.laptops,
    color: Color(0xFF3B3B3B),
    isNew: true,
  ),
  Product(
    id: 'p21',
    nameEn: 'Dell XPS 14',
    nameAr: 'ديل XPS 14',
    brand: 'Dell',
    price: 84999,
    rating: 4.6,
    reviews: 61,
    category: ProductCategory.laptops,
    color: Color(0xFF5C677D),
  ),
  Product(
    id: 'p22',
    nameEn: 'Lenovo IdeaPad Slim 5',
    nameAr: 'لينوفو آيديا باد سليم 5',
    brand: 'Lenovo',
    price: 32999,
    rating: 4.4,
    reviews: 118,
    category: ProductCategory.laptops,
    color: Color(0xFF6B705C),
  ),
  Product(
    id: 'p23',
    nameEn: 'HP Pavilion 15',
    nameAr: 'إتش بي بافيليون 15',
    brand: 'HP',
    price: 28999,
    oldPrice: 31999,
    rating: 4.3,
    reviews: 205,
    category: ProductCategory.laptops,
    color: Color(0xFF8D99AE),
  ),

  // -------------------------------------------------------------- appliances (5)
  Product(
    id: 'p24',
    nameEn: 'LG 9kg Front Load Washer',
    nameAr: 'غسالة إل جي 9 كجم',
    brand: 'LG',
    price: 32999,
    rating: 4.6,
    reviews: 97,
    category: ProductCategory.appliances,
    color: Color(0xFF9EA7AF),
  ),
  Product(
    id: 'p25',
    nameEn: 'Samsung 500L Refrigerator',
    nameAr: 'ثلاجة سامسونج 500 لتر',
    brand: 'Samsung',
    price: 44999,
    oldPrice: 47999,
    rating: 4.5,
    reviews: 84,
    category: ProductCategory.appliances,
    color: Color(0xFF7B8C9B),
  ),
  Product(
    id: 'p26',
    nameEn: 'Bosch Dishwasher',
    nameAr: 'غسالة أطباق بوش',
    brand: 'Bosch',
    price: 38999,
    rating: 4.7,
    reviews: 46,
    category: ProductCategory.appliances,
    color: Color(0xFFA5A58D),
  ),
  Product(
    id: 'p27',
    nameEn: 'Midea 1.5HP Air Conditioner',
    nameAr: 'تكييف ميديا 1.5 حصان',
    brand: 'Midea',
    price: 27999,
    rating: 4.3,
    reviews: 132,
    category: ProductCategory.appliances,
    color: Color(0xFF8FB9A8),
  ),
  Product(
    id: 'p28',
    nameEn: 'Philips Air Purifier',
    nameAr: 'منقي هواء فيليبس',
    brand: 'Philips',
    price: 12999,
    rating: 4.4,
    reviews: 65,
    category: ProductCategory.appliances,
    color: Color(0xFFA3B18A),
  ),

  // ----------------------------------------------------------------- audio (3)
  Product(
    id: 'p29',
    nameEn: 'AirPods Pro 2',
    nameAr: 'إيربودز برو 2',
    brand: 'Apple',
    price: 14999,
    oldPrice: 16999,
    rating: 4.7,
    reviews: 289,
    category: ProductCategory.audio,
    color: Color(0xFFB0B0B0),
  ),
  Product(
    id: 'p30',
    nameEn: 'Sony WH-1000XM5',
    nameAr: 'سوني WH-1000XM5',
    brand: 'Sony',
    price: 18999,
    rating: 4.8,
    reviews: 163,
    category: ProductCategory.audio,
    color: Color(0xFF3D405B),
  ),
  Product(
    id: 'p31',
    nameEn: 'JBL Flip 6',
    nameAr: 'JBL فليب 6',
    brand: 'JBL',
    price: 6999,
    rating: 4.5,
    reviews: 221,
    category: ProductCategory.audio,
    color: Color(0xFFC1666B),
  ),
];

@immutable
class Branch {
  const Branch({
    required this.nameEn,
    required this.nameAr,
    required this.cityKey,
    required this.addressEn,
    required this.addressAr,
    required this.phone,
    required this.hoursKey,
  });

  final String nameEn;
  final String nameAr;
  final String cityKey;
  final String addressEn;
  final String addressAr;
  final String phone;
  final String hoursKey;

  String name(DemoStrings s) => s.isArabic ? nameAr : nameEn;
  String address(DemoStrings s) => s.isArabic ? addressAr : addressEn;
}

const List<Branch> kBranches = <Branch>[
  Branch(
    nameEn: 'Nasr City',
    nameAr: 'مدينة نصر',
    cityKey: 'cairo',
    addressEn: '12 Abbas El Akkad St., Nasr City',
    addressAr: '١٢ شارع عباس العقاد، مدينة نصر',
    phone: '02 2670 1955',
    hoursKey: 'workingHours',
  ),
  Branch(
    nameEn: 'Mohandessin',
    nameAr: 'المهندسين',
    cityKey: 'giza',
    addressEn: '45 Gameat El Dowal St., Mohandessin',
    addressAr: '٤٥ شارع جامعة الدول، المهندسين',
    phone: '02 3345 1955',
    hoursKey: 'workingHours',
  ),
  Branch(
    nameEn: 'Stanley',
    nameAr: 'ستانلي',
    cityKey: 'alexandria',
    addressEn: '8 El Geish Rd., Stanley',
    addressAr: '٨ طريق الجيش، ستانلي',
    phone: '03 546 1955',
    hoursKey: 'workingHours',
  ),
];

/// Hotline used across the customer and driver apps.
const String kHotline = '19555';

/// Free-delivery threshold in EGP.
const double kFreeDeliveryThreshold = 50000;

/// Flat delivery fee in EGP applied below the threshold.
const double kDeliveryFee = 75;

@immutable
class DemoOrder {
  const DemoOrder({
    required this.id,
    required this.dateEn,
    required this.dateAr,
    required this.total,
    required this.itemCount,
    required this.statusKey,
  });

  final String id;
  final String dateEn;
  final String dateAr;
  final double total;
  final int itemCount;

  /// String key resolved through [DemoStrings] (`delivered`, `processing`).
  final String statusKey;

  String date(DemoStrings s) => s.isArabic ? dateAr : dateEn;
}

const List<DemoOrder> kDemoOrders = <DemoOrder>[
  DemoOrder(
    id: 'AD-10482',
    dateEn: '18 Nov 2026',
    dateAr: '١٨ نوفمبر ٢٠٢٦',
    total: 89999,
    itemCount: 1,
    statusKey: 'delivered',
  ),
  DemoOrder(
    id: 'AD-10517',
    dateEn: '2 Dec 2026',
    dateAr: '٢ ديسمبر ٢٠٢٦',
    total: 36999,
    itemCount: 1,
    statusKey: 'processing',
  ),
];
