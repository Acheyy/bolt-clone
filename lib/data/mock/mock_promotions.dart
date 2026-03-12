import '../models/promotion.dart';

class MockPromotions {
  MockPromotions._();

  static List<Promotion> get all => [
        Promotion(
          id: 'promo1',
          title: 'Welcome Ride',
          description: 'Get 50% off your first ride',
          code: 'WELCOME50',
          discountPercent: 50,
          expiresAt: DateTime.now().add(const Duration(days: 30)),
        ),
        Promotion(
          id: 'promo2',
          title: 'Weekend Special',
          description: '20% off weekend rides',
          code: 'WEEKEND20',
          discountPercent: 20,
          expiresAt: DateTime.now().add(const Duration(days: 7)),
        ),
        Promotion(
          id: 'promo3',
          title: 'Refer a Friend',
          description: 'Both get €5 off next ride',
          code: 'REFER5',
          discountPercent: 0,
          expiresAt: DateTime.now().add(const Duration(days: 90)),
        ),
      ];
}
