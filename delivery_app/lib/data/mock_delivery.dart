import 'package:flutter/material.dart';
import 'package:shared_al_durra/shared_al_durra.dart';

enum DeliveryStage { assigned, pickedUp, onTheWay, delivered }

class DeliveryOrder {
  DeliveryOrder({
    required this.id,
    required this.customerEn,
    required this.customerAr,
    required this.phone,
    required this.pickupEn,
    required this.pickupAr,
    required this.dropEn,
    required this.dropAr,
    required this.distanceKm,
    required this.fee,
    required this.itemCount,
    required this.otp,
    this.stage = DeliveryStage.assigned,
  });

  final String id;
  final String customerEn;
  final String customerAr;
  final String phone;
  final String pickupEn;
  final String pickupAr;
  final String dropEn;
  final String dropAr;
  final double distanceKm;
  final double fee;
  final int itemCount;
  final String otp;
  DeliveryStage stage;

  String customer(DemoStrings s) => s.isArabic ? customerAr : customerEn;
  String pickup(DemoStrings s) => s.isArabic ? pickupAr : pickupEn;
  String drop(DemoStrings s) => s.isArabic ? dropAr : dropEn;
}

@immutable
class CompletedDelivery {
  const CompletedDelivery({
    required this.id,
    required this.customerEn,
    required this.customerAr,
    required this.timeEn,
    required this.timeAr,
    required this.amount,
  });

  final String id;
  final String customerEn;
  final String customerAr;
  final String timeEn;
  final String timeAr;
  final double amount;

  String customer(DemoStrings s) => s.isArabic ? customerAr : customerEn;
  String time(DemoStrings s) => s.isArabic ? timeAr : timeEn;
}

List<DeliveryOrder> buildAvailableOrders() => <DeliveryOrder>[
      DeliveryOrder(
        id: 'DL-8841',
        customerEn: 'Mona Saleh',
        customerAr: 'منى صالح',
        phone: '0100 555 8841',
        pickupEn: 'Al Durra, Nasr City',
        pickupAr: 'الدرة، مدينة نصر',
        dropEn: 'Villa 22, Rehab City',
        dropAr: 'فيلا ٢٢، الرحاب',
        distanceKm: 8.4,
        fee: 145,
        itemCount: 2,
        otp: '4271',
      ),
      DeliveryOrder(
        id: 'DL-8842',
        customerEn: 'Youssef Ibrahim',
        customerAr: 'يوسف إبراهيم',
        phone: '0111 222 8842',
        pickupEn: 'Al Durra, Nasr City',
        pickupAr: 'الدرة، مدينة نصر',
        dropEn: '7 El Thawra St., Heliopolis',
        dropAr: '٧ شارع الثورة، مصر الجديدة',
        distanceKm: 4.2,
        fee: 95,
        itemCount: 1,
        otp: '5918',
      ),
      DeliveryOrder(
        id: 'DL-8843',
        customerEn: 'Nour Adel',
        customerAr: 'نور عادل',
        phone: '0122 333 8843',
        pickupEn: 'Al Durra, Mohandessin',
        pickupAr: 'الدرة، المهندسين',
        dropEn: '18 Tahrir St., Dokki',
        dropAr: '١٨ شارع التحرير، الدقي',
        distanceKm: 3.1,
        fee: 85,
        itemCount: 1,
        otp: '3064',
      ),
      DeliveryOrder(
        id: 'DL-8844',
        customerEn: 'Hoda Fahmy',
        customerAr: 'هدى فهمي',
        phone: '0106 444 8844',
        pickupEn: 'Al Durra, Stanley',
        pickupAr: 'الدرة، ستانلي',
        dropEn: '31 El Geish Rd., Sidi Gaber',
        dropAr: '٣١ طريق الجيش، سيدي جابر',
        distanceKm: 5.6,
        fee: 110,
        itemCount: 3,
        otp: '7732',
      ),
      DeliveryOrder(
        id: 'DL-8845',
        customerEn: 'Tarek Samir',
        customerAr: 'طارق سمير',
        phone: '0155 666 8845',
        pickupEn: 'Al Durra, Nasr City',
        pickupAr: 'الدرة، مدينة نصر',
        dropEn: '5 Street 9, Maadi',
        dropAr: '٥ شارع ٩، المعادي',
        distanceKm: 12.3,
        fee: 190,
        itemCount: 1,
        otp: '8490',
      ),
    ];

const List<CompletedDelivery> kCompletedToday = <CompletedDelivery>[
  CompletedDelivery(
    id: 'DL-8839',
    customerEn: 'Omar Khaled',
    customerAr: 'عمر خالد',
    timeEn: '14:20',
    timeAr: '١٤:٢٠',
    amount: 130,
  ),
  CompletedDelivery(
    id: 'DL-8836',
    customerEn: 'Sara Adel',
    customerAr: 'سارة عادل',
    timeEn: '12:05',
    timeAr: '١٢:٠٥',
    amount: 95,
  ),
  CompletedDelivery(
    id: 'DL-8831',
    customerEn: 'Hassan Ali',
    customerAr: 'حسن علي',
    timeEn: '10:40',
    timeAr: '١٠:٤٠',
    amount: 150,
  ),
];

/// Earnings already booked earlier today (before the three listed trips).
const double kBaseEarnings = 865;

/// Deliveries already completed earlier today.
const int kBaseDeliveries = 5;
