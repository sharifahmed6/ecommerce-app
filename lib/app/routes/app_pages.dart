import 'package:get/get.dart';

import '../modules/all_popular_product/bindings/all_popular_product_binding.dart';
import '../modules/all_popular_product/views/all_popular_product_view.dart';
import '../modules/analytics_screen/bindings/analytics_screen_binding.dart';
import '../modules/analytics_screen/views/analytics_screen_view.dart';
import '../modules/appearance_branding/bindings/appearance_branding_binding.dart';
import '../modules/appearance_branding/views/appearance_branding_view.dart';
import '../modules/auth/choose_store_name/bindings/auth_choose_store_name_binding.dart';
import '../modules/auth/choose_store_name/views/auth_choose_store_name_view.dart';
import '../modules/auth/forgot_otp_verify/bindings/auth_forgot_otp_verify_binding.dart';
import '../modules/auth/forgot_otp_verify/views/auth_forgot_otp_verify_view.dart';
import '../modules/auth/forgot_password/bindings/auth_forgot_password_binding.dart';
import '../modules/auth/forgot_password/views/auth_forgot_password_view.dart';
import '../modules/auth/forgot_password_email/bindings/auth_forgot_password_email_binding.dart';
import '../modules/auth/forgot_password_email/views/auth_forgot_password_email_view.dart';
import '../modules/auth/gmail_selected_screen/bindings/auth_gmail_selected_screen_binding.dart';
import '../modules/auth/gmail_selected_screen/views/auth_gmail_selected_screen_view.dart';
import '../modules/auth/login_screen/bindings/auth_login_screen_binding.dart';
import '../modules/auth/login_screen/views/auth_login_screen_view.dart';
import '../modules/auth/selected_country/bindings/auth_selected_country_binding.dart';
import '../modules/auth/selected_country/views/auth_selected_country_view.dart';
import '../modules/auth/selected_currency/bindings/auth_selected_currency_binding.dart';
import '../modules/auth/selected_currency/views/auth_selected_currency_view.dart';
import '../modules/auth/sign_otp/bindings/auth_sign_otp_binding.dart';
import '../modules/auth/sign_otp/views/auth_sign_otp_view.dart';
import '../modules/auth/signup_screen/bindings/auth_signup_screen_binding.dart';
import '../modules/auth/signup_screen/views/auth_signup_screen_view.dart';
import '../modules/bottom_navbar/bindings/bottom_navbar_binding.dart';
import '../modules/bottom_navbar/views/bottom_navbar_view.dart';
import '../modules/create_discount_screen/bindings/create_discount_screen_binding.dart';
import '../modules/create_discount_screen/views/create_discount_screen_view.dart';
import '../modules/discount_list_screen/bindings/discount_list_screen_binding.dart';
import '../modules/discount_list_screen/views/discount_list_screen_view.dart';
import '../modules/edit_profile/bindings/edit_profile_binding.dart';
import '../modules/edit_profile/views/edit_profile_view.dart';
import '../modules/faq_screen/bindings/faq_screen_binding.dart';
import '../modules/faq_screen/views/faq_screen_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/notification_screen/bindings/notification_screen_binding.dart';
import '../modules/notification_screen/views/notification_screen_view.dart';
import '../modules/onboarding_screen/bindings/onboarding_screen_binding.dart';
import '../modules/onboarding_screen/views/onboarding_screen_view.dart';
import '../modules/order_screen/bindings/order_screen_binding.dart';
import '../modules/order_screen/views/order_screen_view.dart';
import '../modules/payments/bindings/payments_binding.dart';
import '../modules/payments/views/payments_view.dart';
import '../modules/privacy_policy_screen/bindings/privacy_policy_screen_binding.dart';
import '../modules/privacy_policy_screen/views/privacy_policy_screen_view.dart';
import '../modules/product_edit/bindings/product_edit_binding.dart';
import '../modules/product_edit/views/product_edit_view.dart';
import '../modules/product_screen/bindings/product_screen_binding.dart';
import '../modules/product_screen/views/product_screen_view.dart';
import '../modules/profile_screen/bindings/profile_screen_binding.dart';
import '../modules/profile_screen/views/profile_screen_view.dart';
import '../modules/refund_policy/bindings/refund_policy_binding.dart';
import '../modules/refund_policy/views/refund_policy_view.dart';
import '../modules/splash_screen/bindings/splash_screen_binding.dart';
import '../modules/splash_screen/views/splash_screen_view.dart';
import '../modules/store_setting/account_activity/bindings/store_setting_account_activity_binding.dart';
import '../modules/store_setting/account_activity/views/store_setting_account_activity_view.dart';
import '../modules/store_setting/app_language/bindings/store_setting_app_language_binding.dart';
import '../modules/store_setting/app_language/views/store_setting_app_language_view.dart';
import '../modules/store_setting/change_password/bindings/store_setting_change_password_binding.dart';
import '../modules/store_setting/change_password/views/store_setting_change_password_view.dart';
import '../modules/store_setting/domain_settings/bindings/store_setting_domain_settings_binding.dart';
import '../modules/store_setting/domain_settings/views/store_setting_domain_settings_view.dart';
import '../modules/store_setting/setup_payments/bindings/store_setting_setup_payments_binding.dart';
import '../modules/store_setting/setup_payments/views/store_setting_setup_payments_view.dart';
import '../modules/store_setting/shipping_and_delivery/bindings/store_setting_shipping_and_delivery_binding.dart';
import '../modules/store_setting/shipping_and_delivery/views/store_setting_shipping_and_delivery_view.dart';
import '../modules/store_setting/social_links/bindings/store_setting_social_links_binding.dart';
import '../modules/store_setting/social_links/views/store_setting_social_links_view.dart';
import '../modules/store_setting/store_setting_screen/bindings/store_setting_screen_binding.dart';
import '../modules/store_setting/store_setting_screen/views/store_setting_screen_view.dart';
import '../modules/store_setting/tax_settings/bindings/store_setting_tax_settings_binding.dart';
import '../modules/store_setting/tax_settings/views/store_setting_tax_settings_view.dart';
import '../modules/store_setting/theme/bindings/store_setting_theme_binding.dart';
import '../modules/store_setting/theme/views/store_setting_theme_view.dart';
import '../modules/store_setting/whatsapp_contact/bindings/store_setting_whatsapp_contact_binding.dart';
import '../modules/store_setting/whatsapp_contact/views/store_setting_whatsapp_contact_view.dart';
import '../modules/term_condition/bindings/term_condition_binding.dart';
import '../modules/term_condition/views/term_condition_view.dart';
import '../modules/wallet/bindings/wallet_binding.dart';
import '../modules/wallet/views/wallet_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH_SCREEN;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH_SCREEN,
      page: () => const SplashScreenView(),
      binding: SplashScreenBinding(),
    ),
    GetPage(
      name: _Paths.ONBOARDING_SCREEN,
      page: () => OnboardingScreenView(),
      binding: OnboardingScreenBinding(),
    ),
    GetPage(
      name: _Paths.AUTH_LOGIN_SCREEN,
      page: () => const AuthLoginScreenView(),
      binding: AuthLoginScreenBinding(),
    ),
    GetPage(
      name: _Paths.AUTH_SIGNUP_SCREEN,
      page: () => const AuthSignupScreenView(),
      binding: AuthSignupScreenBinding(),
    ),
    GetPage(
      name: _Paths.AUTH_GMAIL_SELECTED_SCREEN,
      page: () => const AuthGmailSelectedScreenView(),
      binding: AuthGmailSelectedScreenBinding(),
    ),
    GetPage(
      name: _Paths.AUTH_CHOOSE_STORE_NAME,
      page: () => const AuthChooseStoreNameView(),
      binding: AuthChooseStoreNameBinding(),
    ),
    GetPage(
      name: _Paths.AUTH_FORGOT_PASSWORD,
      page: () => const AuthForgotPasswordView(),
      binding: AuthForgotPasswordBinding(),
    ),
    GetPage(
      name: _Paths.AUTH_FORGOT_OTP_VERIFY,
      page: () => const AuthForgotOtpVerifyView(),
      binding: AuthForgotOtpVerifyBinding(),
    ),
    GetPage(
      name: _Paths.AUTH_SIGN_OTP,
      page: () => const AuthSignOtpView(),
      binding: AuthSignOtpBinding(),
    ),
    GetPage(
      name: _Paths.AUTH_FORGOT_PASSWORD_EMAIL,
      page: () => const AuthForgotPasswordEmailView(),
      binding: AuthForgotPasswordEmailBinding(),
    ),
    GetPage(
      name: _Paths.BOTTOM_NAVBAR,
      page: () => BottomNavbarView(),
      binding: BottomNavbarBinding(),
    ),
    GetPage(
      name: _Paths.ALL_POPULAR_PRODUCT,
      page: () => const AllPopularProductView(),
      binding: AllPopularProductBinding(),
    ),
    GetPage(
      name: _Paths.NOTIFICATION_SCREEN,
      page: () => const NotificationScreenView(),
      binding: NotificationScreenBinding(),
    ),
    GetPage(
      name: _Paths.DISCOUNT_LIST_SCREEN,
      page: () => const DiscountListScreenView(),
      binding: DiscountListScreenBinding(),
    ),
    GetPage(
      name: _Paths.CREATE_DISCOUNT_SCREEN,
      page: () => CreateDiscountScreenView(),
      binding: CreateDiscountScreenBinding(),
    ),
    GetPage(
      name: _Paths.ORDER_SCREEN,
      page: () => const OrderScreenView(),
      binding: OrderScreenBinding(),
    ),
    GetPage(
      name: _Paths.PRODUCT_SCREEN,
      page: () => const ProductScreenView(),
      binding: ProductScreenBinding(),
    ),
    GetPage(
      name: _Paths.PRODUCT_EDIT,
      page: () => const ProductEditView(),
      binding: ProductEditBinding(),
    ),
    GetPage(
      name: _Paths.ANALYTICS_SCREEN,
      page: () => const AnalyticsScreenView(),
      binding: AnalyticsScreenBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE_SCREEN,
      page: () => const ProfileScreenView(),
      binding: ProfileScreenBinding(),
    ),
    GetPage(
      name: _Paths.STORE_SETTING_SCREEN,
      page: () => const StoreSettingScreenView(),
      binding: StoreSettingScreenBinding(),
    ),
    GetPage(
      name: _Paths.EDIT_PROFILE,
      page: () => const EditProfileView(),
      binding: EditProfileBinding(),
    ),
    GetPage(
      name: _Paths.APPEARANCE_BRANDING,
      page: () => const AppearanceBrandingView(),
      binding: AppearanceBrandingBinding(),
    ),
    GetPage(
      name: _Paths.AUTH_SELECTED_COUNTRY,
      page: () => const AuthSelectedCountryView(),
      binding: AuthSelectedCountryBinding(),
    ),
    GetPage(
      name: _Paths.AUTH_SELECTED_CURRENCY,
      page: () => const AuthSelectedCurrencyView(),
      binding: AuthSelectedCurrencyBinding(),
    ),
    GetPage(
      name: _Paths.STORE_SETTING_THEME,
      page: () => const StoreSettingThemeView(),
      binding: StoreSettingThemeBinding(),
    ),
    GetPage(
      name: _Paths.STORE_SETTING_SETUP_PAYMENTS,
      page: () => const StoreSettingSetupPaymentsView(),
      binding: StoreSettingSetupPaymentsBinding(),
    ),
    GetPage(
      name: _Paths.STORE_SETTING_WHATSAPP_CONTACT,
      page: () => const StoreSettingWhatsappContactView(),
      binding: StoreSettingWhatsappContactBinding(),
    ),
    GetPage(
      name: _Paths.STORE_SETTING_TAX_SETTINGS,
      page: () => const StoreSettingTaxSettingsView(),
      binding: StoreSettingTaxSettingsBinding(),
    ),
    GetPage(
      name: _Paths.STORE_SETTING_SHIPPING_AND_DELIVERY,
      page: () => const StoreSettingShippingAndDeliveryView(),
      binding: StoreSettingShippingAndDeliveryBinding(),
    ),
    GetPage(
      name: _Paths.STORE_SETTING_DOMAIN_SETTINGS,
      page: () => const StoreSettingDomainSettingsView(),
      binding: StoreSettingDomainSettingsBinding(),
    ),
    GetPage(
      name: _Paths.STORE_SETTING_SOCIAL_LINKS,
      page: () => const StoreSettingSocialLinksView(),
      binding: StoreSettingSocialLinksBinding(),
    ),
    GetPage(
      name: _Paths.STORE_SETTING_ACCOUNT_ACTIVITY,
      page: () => const StoreSettingAccountActivityView(),
      binding: StoreSettingAccountActivityBinding(),
    ),
    GetPage(
      name: _Paths.STORE_SETTING_CHANGE_PASSWORD,
      page: () => const StoreSettingChangePasswordView(),
      binding: StoreSettingChangePasswordBinding(),
    ),
    GetPage(
      name: _Paths.STORE_SETTING_APP_LANGUAGE,
      page: () => const StoreSettingAppLanguageView(),
      binding: StoreSettingAppLanguageBinding(),
    ),
    GetPage(
      name: _Paths.PAYMENTS,
      page: () => const PaymentsView(),
      binding: PaymentsBinding(),
    ),
    GetPage(
      name: _Paths.WALLET,
      page: () => const WalletView(),
      binding: WalletBinding(),
    ),
    GetPage(
      name: _Paths.TERM_CONDITION,
      page: () => const TermConditionView(),
      binding: TermConditionBinding(),
    ),
    GetPage(
      name: _Paths.PRIVACY_POLICY_SCREEN,
      page: () => const PrivacyPolicyScreenView(),
      binding: PrivacyPolicyScreenBinding(),
    ),
    GetPage(
      name: _Paths.REFUND_POLICY,
      page: () => const RefundPolicyView(),
      binding: RefundPolicyBinding(),
    ),
    GetPage(
      name: _Paths.FAQ_SCREEN,
      page: () => const FaqScreenView(),
      binding: FaqScreenBinding(),
    ),
  ];
}
