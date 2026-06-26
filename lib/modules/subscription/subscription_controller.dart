import 'package:get/get.dart';

class SubscriptionController extends GetxController {
  final RxString selectedPlan = 'Standard'.obs;

  final plans = [
    {
      'name': 'Basic',
      'price': '\$29',
      'period': '/month',
      'features': [
        'Up to 100 customers',
        'Up to 500 products',
        'Basic reports',
        'Email support',
      ],
    },
    {
      'name': 'Standard',
      'price': '\$99',
      'period': '/month',
      'features': [
        'Up to 1,000 customers',
        'Up to 5,000 products',
        'Advanced reports',
        'Priority support',
        'Barcode scanner',
      ],
    },
    {
      'name': 'Premium',
      'price': '\$299',
      'period': '/month',
      'features': [
        'Unlimited customers',
        'Unlimited products',
        'Custom reports',
        '24/7 support',
        'Barcode scanner',
        'Multi-user access',
        'API access',
      ],
    },
  ];
}
