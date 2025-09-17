import 'onboarding_item.dart';

class OnboardingInfo {
  static List<OnboardingItem> getItems() {
    return [
      OnboardingItem(
        imageAsset: 'assets/images/onboarding1.png',
        title: 'Welcome',
        description: 'Discover amazing products at unbeatable prices.',
      ),
      OnboardingItem(
        imageAsset: 'assets/images/onboarding2.png',
        title: 'Fast Delivery',
        description: 'Get your orders delivered fast and securely.',
      ),
      OnboardingItem(
        imageAsset: 'assets/images/onboarding3.png',
        title: 'Easy Payments',
        description: 'Enjoy secure and flexible payment options.',
      ),
    ];
  }
}
