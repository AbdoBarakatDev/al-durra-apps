import 'package:flutter/material.dart';

/// Small, dependency-free localization layer used by both demo apps.
///
/// The apps are demos with a fixed set of strings, so a static dictionary is
/// simpler (and more reliable) than wiring up ARB generation. Arabic and
/// English are both first-class and support RTL automatically.
class DemoStrings {
  const DemoStrings({required this.isArabic});

  final bool isArabic;

  static const Map<String, List<String>> _values = <String, List<String>>{
    // ------------------------------------------------------------------ common
    'appName': ['Al Durra Electronics', 'الدرة للإلكترونيات'],
    'appNameShort': ['Al Durra', 'الدرة'],
    'tagline': ['Technology worth your name.', 'تقنية تستحق اسمك.'],
    'version': ['Version 1.0.0 (build 1)', 'الإصدار ١.٠.٠ (بنية ١)'],
    'demoMode': ['Demo mode', 'وضع العرض التجريبي'],
    'demoData':
        ['All data is local and mocked for this demo.', 'جميع البيانات محلية وتجريبية لهذا العرض.'],
    'continueLabel': ['Continue', 'متابعة'],
    'skip': ['Skip', 'تخطٍ'],
    'next': ['Next', 'التالي'],
    'getStarted': ['Get started', 'ابدأ الآن'],
    'back': ['Back', 'رجوع'],
    'cancel': ['Cancel', 'إلغاء'],
    'confirm': ['Confirm', 'تأكيد'],
    'done': ['Done', 'تم'],
    'close': ['Close', 'إغلاق'],
    'search': ['Search', 'بحث'],
    'searchHint': ['Search products, brands...', 'ابحث عن منتج أو ماركة...'],
    'home': ['Home', 'الرئيسية'],
    'categories': ['Categories', 'الأقسام'],
    'orders': ['Orders', 'الطلبات'],
    'profile': ['Profile', 'حسابي'],
    'cart': ['Cart', 'السلة'],
    'checkout': ['Checkout', 'إتمام الطلب'],
    'support': ['Support', 'الدعم'],
    'hotline': ['Hotline', 'الخط الساخن'],
    'branches': ['Branches', 'الفروع'],
    'workingHours': ['Sat–Thu, 10:00–22:00', 'السبت–الخميس، ١٠:٠٠–٢٢:٠٠'],
    'callUs': ['Call us', 'اتصل بنا'],
    'whatsapp': ['WhatsApp', 'واتساب'],
    'chat': ['Live chat', 'محادثة مباشرة'],
    'faq': ['Frequently asked questions', 'الأسئلة الشائعة'],
    'item': ['item', 'منتج'],
    'items': ['items', 'منتجات'],
    'emptyCart': ['Your cart is empty', 'سلة المشتريات فارغة'],
    'emptyCartHint':
        ['Browse the catalogue and add something you love.', 'تصفح المنتجات وأضف ما يعجبك.'],
    'browseProducts': ['Browse products', 'تصفح المنتجات'],
    'subtotal': ['Subtotal', 'المجموع الفرعي'],
    'delivery': ['Delivery', 'التوصيل'],
    'deliveryFee': ['Delivery fee', 'رسوم التوصيل'],
    'free': ['Free', 'مجاناً'],
    'total': ['Total', 'الإجمالي'],
    'quantity': ['Quantity', 'الكمية'],
    'addToCart': ['Add to cart', 'أضف إلى السلة'],
    'buyNow': ['Buy now', 'اشترِ الآن'],
    'addedToCart': ['Added to cart', 'تمت الإضافة إلى السلة'],
    'inStock': ['In stock', 'متوفر'],
    'outOfStock': ['Out of stock', 'غير متوفر'],
    'rating': ['Rating', 'التقييم'],
    'reviews': ['reviews', 'تقييم'],
    'brand': ['Brand', 'الماركة'],
    'description': ['Description', 'الوصف'],
    'productDescription': [
      'Genuine {brand} {category} from Al Durra, sealed with a local warranty and eligible for 14-day returns.',
      'منتج {brand} {category} أصلي من الدرة، مغلق بضمان محلي ومؤهل للاسترجاع خلال ١٤ يوماً.'
    ],
    'specifications': ['Specifications', 'المواصفات'],
    'deliveryInfo': ['Delivery & returns', 'التوصيل والاسترجاع'],
    'deliveryText': [
      'Free delivery on orders over EGP 50,000. 14-day returns on unopened items.',
      'توصيل مجاني للطلبات فوق ٥٠٬٠٠٠ ج.م. استرجاع خلال ١٤ يوماً للمنتجات غير المفتوحة.'
    ],
    'newBadge': ['New', 'جديد'],
    'saleBadge': ['Sale', 'خصم'],
    'seeAll': ['See all', 'عرض الكل'],
    'all': ['All', 'الكل'],
    'featured': ['Featured products', 'منتجات مميزة'],
    'shopByCategory': ['Shop by category', 'تسوق حسب القسم'],
    'announcement': [
      'Free delivery on orders over EGP 50,000',
      'توصيل مجاني للطلبات فوق ٥٠٬٠٠٠ ج.م'
    ],
    'orderSummary': ['Order summary', 'ملخص الطلب'],
    'fullName': ['Full name', 'الاسم بالكامل'],
    'phone': ['Phone number', 'رقم الهاتف'],
    'address': ['Delivery address', 'عنوان التوصيل'],
    'selectBranch': ['Select branch', 'اختر الفرع'],
    'notes': ['Order notes', 'ملاحظات الطلب'],
    'optional': ['Optional', 'اختياري'],
    'paymentMethod': ['Payment method', 'طريقة الدفع'],
    'cashOnDelivery': ['Cash on delivery', 'الدفع عند الاستلام'],
    'cardPayment': ['Card (demo)', 'بطاقة (تجريبي)'],
    'placeOrder': ['Place order', 'تأكيد الطلب'],
    'orderConfirmed': ['Order confirmed', 'تم تأكيد الطلب'],
    'thankYou': [
      'Thank you, your order is on its way.',
      'شكراً لك، طلبك في الطريق إليك.'
    ],
    'orderNumber': ['Order number', 'رقم الطلب'],
    'estimatedDelivery': ['Estimated delivery', 'وقت التوصيل المتوقع'],
    'deliveryWindow': ['Within 24–48 hours', 'خلال ٢٤–٤٨ ساعة'],
    'continueShopping': ['Continue shopping', 'متابعة التسوق'],
    'trackOrder': ['Track order', 'تتبع الطلب'],
    'orderDetails': ['Order details', 'تفاصيل الطلب'],
    'status': ['Status', 'الحالة'],
    'processing': ['Processing', 'قيد التجهيز'],
    'shipped': ['Shipped', 'تم الشحن'],
    'delivered': ['Delivered', 'تم التوصيل'],
    'pickup': ['Pickup from branch', 'الاستلام من الفرع'],
    'pickupStep': ['Pickup', 'الاستلام'],
    'freePickup': ['Free pickup from any branch', 'استلام مجاني من أي فرع'],
    'promoTitle': ['Al Durra Technology Days', 'أيام الدرة للتكنولوجيا'],
    'promoSubtitle': [
      'Up to 15% off phones and laptops',
      'خصومات حتى ١٥٪ على الهواتف واللابتوبات'
    ],
    'shopNow': ['Shop now', 'تسوق الآن'],
    'profileName': ['Ahmed Hassan', 'أحمد حسن'],
    'profileEmail': ['ahmed.hassan@example.com', 'ahmed.hassan@example.com'],
    'memberSince': ['Al Durra member since 2021', 'عضو الدرة منذ ٢٠٢١'],
    'orderHistory': ['Order history', 'سجل الطلبات'],
    'noOrders': ["You haven't placed an order yet.", 'لم تقم بأي طلب بعد.'],
    'settings': ['Settings', 'الإعدادات'],
    'language': ['Language', 'اللغة'],
    'english': ['English', 'الإنجليزية'],
    'arabic': ['العربية', 'العربية'],
    'appearance': ['Appearance', 'المظهر'],
    'light': ['Light', 'فاتح'],
    'dark': ['Dark', 'داكن'],
    'system': ['System', 'النظام'],
    'demoControls': ['Demo controls', 'أدوات العرض'],
    'restartDemo': ['Restart demo', 'إعادة تشغيل العرض'],
    'resetDemo': ['Reset demo data', 'إعادة ضبط بيانات العرض'],
    'tapFiveTimes': [
      'Tap the version 5 times for demo controls.',
      'اضغط على الإصدار ٥ مرات للوصول إلى أدوات العرض.'
    ],
    'changedLanguage': ['Language updated', 'تم تغيير اللغة'],
    'themeUpdated': ['Theme updated', 'تم تغيير المظهر'],
    'demoReset': ['Demo data reset', 'تم إعادة ضبط البيانات'],
    'helpCenter': ['Help center', 'مركز المساعدة'],
    'contactSupport': ['Contact support', 'تواصل مع الدعم'],
    'howCanWeHelp': ['How can we help you today?', 'كيف يمكننا مساعدتك اليوم؟'],
    'brandStory': ['About Al Durra', 'عن الدرة'],
    'brandStoryText': [
      'Al Durra Electronics has served Egyptian homes since 1982 with trusted brands, honest prices and local service.',
      'تخدم الدرة للإلكترونيات البيوت المصرية منذ عام ١٩٨٢ بعلامات موثوقة وأسعار عادلة وخدمة محلية.'
    ],
    'selectLanguage': ['Select language', 'اختر اللغة'],
    'city': ['City', 'المدينة'],
    'availableAt': ['Available at', 'متوفر في'],
    'viewBranch': ['View branch', 'عرض الفرع'],
    'openingHours': ['Opening hours', 'ساعات العمل'],
    'directions': ['Get directions', 'الاتجاهات'],

    // --------------------------------------------------------------- catalogue
    'onboarding1Title': ['Everything tech, one store', 'كل التقنية في متجر واحد'],
    'onboarding1Sub': [
      'Phones, laptops, TVs and home appliances from trusted brands.',
      'هواتف ولابتوبات وتلفزيونات وأجهزة منزلية من علامات موثوقة.'
    ],
    'onboarding2Title': ['Pay your way', 'ادفع بالطريقة التي تناسبك'],
    'onboarding2Sub': [
      'Cash on delivery or card — simple and secure in the live store.',
      'الدفع عند الاستلام أو بالبطاقة — بسيط وآمن في المتجر الحقيقي.'
    ],
    'onboarding3Title': ['Delivered to your door', 'حتى باب منزلك'],
    'onboarding3Sub': [
      'Free delivery over EGP 50,000, or pick up from a branch in Cairo, Giza or Alexandria.',
      'توصيل مجاني فوق ٥٠٬٠٠٠ ج.م، أو استلام من فرع في القاهرة أو الجيزة أو الإسكندرية.'
    ],
    'onboardingDriverTitle': ['Flexible work, fair pay', 'عمل مرن وأجر عادل'],
    'onboardingDriverSub': [
      'Accept nearby orders when it suits you and track every pound you earn.',
      'اقبل الطلبات القريبة عندما يناسبك وتابع كل جنيه تكسبه.'
    ],
    'catPhones': ['Phones', 'هواتف'],
    'catTablets': ['Tablets', 'تابلت'],
    'catTvs': ['TVs & displays', 'تلفزيونات وشاشات'],
    'catLaptops': ['Laptops', 'لابتوبات'],
    'catAppliances': ['Home appliances', 'أجهزة منزلية'],
    'catAudio': ['Audio', 'صوتيات'],
    'greeting': ['Hello, Ahmed', 'أهلاً أحمد'],
    'homeSubtitle': [
      'Genuine products, local warranty.',
      'منتجات أصلية بضمان محلي.'
    ],
    'noResults': [
      'No products match your search.',
      'لا توجد منتجات مطابقة لبحثك.'
    ],
    'dealsOfTheDay': ['Deals of the day', 'عروض اليوم'],
    'warranty': ['2-year local warranty', 'ضمان محلي سنتين'],
    'genuine': ['100% genuine', 'أصلي 100٪'],
    'returns': ['14-day returns', 'استرجاع خلال 14 يوماً'],
    'deliveryAddressHint': [
      'Street, building, apartment...',
      'الشارع، المبنى، الشقة...'
    ],
    'requiredField': ['This field is required', 'هذا الحقل مطلوب'],
    'invalidPhone': ['Enter a valid phone number', 'أدخل رقم هاتف صحيح'],
    'payment': ['Payment', 'الدفع'],
    'cardDemoNote': [
      'Card payments are simulated in this demo.',
      'الدفع بالبطاقة محاكاة داخل هذا العرض.'
    ],
    'chooseDelivery': ['Delivery', 'التوصيل'],
    'choosePickup': ['Pickup', 'الاستلام'],
    'deliveryToAddress': ['Deliver to my address', 'التوصيل إلى عنواني'],
    'orderPlacedNote': [
      'A confirmation SMS would be sent in the live store.',
      'في المتجر الحقيقي ستصل رسالة تأكيد على هاتفك.'
    ],
    'viewCart': ['View cart', 'عرض السلة'],
    'clearCart': ['Clear cart', 'إفراغ السلة'],
    'remove': ['Remove', 'إزالة'],
    'freeDeliveryHint': [
      'Add {amount} more for free delivery.',
      'أضف {amount} للحصول على توصيل مجاني.'
    ],
    'freeDeliveryReached': [
      'You unlocked free delivery.',
      'حصلت على توصيل مجاني.'
    ],
    'orderPlaced': ['Order placed', 'تم إنشاء الطلب'],
    'trackingTimeline': ['Tracking timeline', 'مراحل الطلب'],
    'contactInfo': ['Contact information', 'معلومات التواصل'],
    'savedAddress': ['Saved address', 'العنوان المحفوظ'],
    'account': ['Account', 'الحساب'],
    'myOrders': ['My orders', 'طلباتي'],
    'savedItems': ['Saved items', 'المحفوظة'],
    'about': ['About', 'عن التطبيق'],
    'logout': ['Log out', 'تسجيل الخروج'],
    'demoLogoutNote': ['This is a demo account.', 'هذا حساب تجريبي.'],
    'orderTotal': ['Order total', 'إجمالي الطلب'],
    'itemsCount': ['{count} items', '{count} منتجات'],
    'phoneCopied': ['Phone number copied', 'تم نسخ رقم الهاتف'],
    'demoAction': ['Demo action — no real call placed.', 'إجراء تجريبي — لا يتم اتصال حقيقي.'],
    'yourMessage': ['Your message', 'رسالتك'],
    'sendMessage': ['Send message', 'إرسال الرسالة'],
    'messageSent': ['Message sent to support.', 'تم إرسال الرسالة للدعم.'],
    'faq1Q': ['How long does delivery take?', 'كم يستغرق التوصيل؟'],
    'faq1A': [
      'Cairo and Giza orders arrive within 24 hours; Alexandria within 48 hours.',
      'طلبات القاهرة والجيزة تصل خلال ٢٤ ساعة؛ الإسكندرية خلال ٤٨ ساعة.'
    ],
    'faq2Q': ['Can I pay cash on delivery?', 'هل يمكنني الدفع عند الاستلام؟'],
    'faq2A': [
      'Yes, cash on delivery is available on all orders.',
      'نعم، الدفع عند الاستلام متاح على جميع الطلبات.'
    ],
    'faq3Q': ['What is the return policy?', 'ما هي سياسة الاسترجاع؟'],
    'faq3A': [
      'Unopened items can be returned within 14 days with the receipt.',
      'يمكن استرجاع المنتجات غير المفتوحة خلال ١٤ يوماً مع الفاتورة.'
    ],
    'faq4Q': ['Is the warranty local?', 'هل الضمان محلي؟'],
    'faq4A': [
      'All products carry a 2-year local warranty through Al Durra.',
      'جميع المنتجات بضمان محلي سنتين من الدرة.'
    ],
    'branchesSubtitle': [
      'Visit us in Cairo, Giza or Alexandria.',
      'زورونا في القاهرة أو الجيزة أو الإسكندرية.'
    ],
    'cairo': ['Cairo', 'القاهرة'],
    'giza': ['Giza', 'الجيزة'],
    'alexandria': ['Alexandria', 'الإسكندرية'],

    // ---------------------------------------------------------------- delivery
    'driverAppName': ['Al Durra Delivery', 'الدرة للتوصيل'],
    'driverTagline': [
      'Delivering trust, one order at a time.',
      'نوصل الثقة، طلباً بعد طلب.'
    ],
    'welcomeDriver': ['Welcome, driver', 'أهلاً بك أيها الكابتن'],
    'welcomeDriverSub': [
      'Your route to flexible earnings starts here.',
      'طريقك إلى دخل مرن يبدأ من هنا.'
    ],
    'vehicleSelection': ['Choose your vehicle', 'اختر وسيلة التوصيل'],
    'vehicleSub': [
      'Motorcycle, car or van — pick what you drive today.',
      'موتوسيكل أو سيارة أو فان — اختر ما تقوده اليوم.'
    ],
    'documentUpload': ['Upload documents', 'ارفع مستنداتك'],
    'documentSub': [
      'Licence, national ID and vehicle papers.',
      'رخصة القيادة والبطاقة والرخصة.'
    ],
    'goOnline': ['Go online', 'ابدأ العمل'],
    'goOnlineSub': [
      'Set your status and start receiving nearby orders.',
      'حدد حالتك وابدأ استقبال الطلبات القريبة.'
    ],
    'dashboard': ['Dashboard', 'لوحة التحكم'],
    'earnings': ['Earnings', 'الأرباح'],
    'todayEarnings': ["Today's earnings", 'أرباح اليوم'],
    'weekEarnings': ['This week', 'هذا الأسبوع'],
    'totalDeliveries': ['Deliveries', 'عمليات التوصيل'],
    'online': ['Online', 'متصل'],
    'offline': ['Offline', 'غير متصل'],
    'goOnlineToggle': ['You are online', 'أنت متصل الآن'],
    'goOfflineToggle': ['You are offline', 'أنت غير متصل'],
    'onlineHint': [
      'You are visible to dispatch and will receive orders.',
      'أنت ظاهر للموزع وستستلم الطلبات.'
    ],
    'offlineHint': [
      'Go online to receive new orders.',
      'ابدأ العمل لاستلام طلبات جديدة.'
    ],
    'currentOrder': ['Current order', 'الطلب الحالي'],
    'noCurrentOrder': ['No active order', 'لا يوجد طلب حالي'],
    'noCurrentOrderHint': [
      'New assignments appear here automatically.',
      'ستظهر الطلبات الجديدة هنا تلقائياً.'
    ],
    'availableOrders': ['Available orders', 'الطلبات المتاحة'],
    'noAvailableOrders': [
      'No orders available right now.',
      'لا توجد طلبات متاحة الآن.'
    ],
    'acceptOrder': ['Accept order', 'قبول الطلب'],
    'rejectOrder': ['Pass', 'تجاهل'],
    'orderAccepted': ['Order accepted', 'تم قبول الطلب'],
    'distance': ['Distance', 'المسافة'],
    'fee': ['Delivery fee', 'رسوم التوصيل'],
    'pickupFrom': ['Pickup from', 'الاستلام من'],
    'deliverTo': ['Deliver to', 'التوصيل إلى'],
    'customer': ['Customer', 'العميل'],
    'confirmPickup': ['Confirm pickup', 'تأكيد الاستلام'],
    'pickedUp': ['Package picked up', 'تم استلام الشحنة'],
    'onTheWay': ['On the way', 'في الطريق'],
    'arrived': ['Arrived', 'وصلت'],
    'enterOtp': [
      "Enter the customer's 4-digit code",
      'أدخل رمز العميل المكوّن من ٤ أرقام'
    ],
    'otpHint': ['4-digit code', 'رمز من ٤ أرقام'],
    'otpError': ['Incorrect code, try again.', 'الرمز غير صحيح، حاول مرة أخرى.'],
    'confirmDelivery': ['Complete delivery', 'إتمام التوصيل'],
    'deliveryComplete': ['Delivery complete', 'تم التوصيل بنجاح'],
    'greatJob': [
      'Great job! Your earnings have been updated.',
      'عمل رائع! تم تحديث أرباحك.'
    ],
    'backToDashboard': ['Back to dashboard', 'العودة إلى لوحة التحكم'],
    'orderDetailsTitle': ['Order details', 'تفاصيل الطلب'],
    'navigate': ['Navigate', 'الملاحة'],
    'callCustomer': ['Call customer', 'اتصل بالعميل'],
    'recentDeliveries': ['Recent deliveries', 'آخر عمليات التوصيل'],
    'noDeliveries': ['No deliveries yet today.', 'لا توجد توصيلات اليوم بعد.'],
    'payout': ['Next payout', 'الدفعة القادمة'],
    'payoutValue': ['Sunday, EGP 4,850', 'الأحد، ٤٬٨٥٠ ج.م'],
    'acceptance': ['Acceptance rate', 'نسبة القبول'],
    'onTime': ['On-time rate', 'الالتزام بالمواعيد'],
    'reportIssue': ['Report an issue', 'الإبلاغ عن مشكلة'],
    'issueHint': ['Describe what happened...', 'اوصف ما حدث...'],
    'submitIssue': ['Submit', 'إرسال'],
    'issueSubmitted': ['Issue submitted to support.', 'تم إرسال المشكلة للدعم.'],
    'driverSupport': ['Driver support', 'دعم الكباتن'],
    'driverSupportSub': [
      "We're available 24/7 for on-trip issues.",
      'متاحون ٢٤/٧ لمشاكل الرحلات.'
    ],
    'emergency': ['Emergency? Call 19555', 'حالة طارئة؟ اتصل بـ ١٩٥٥٥'],
    'verified': ['Verified', 'موثّق'],
    'pending': ['Pending', 'قيد المراجعة'],
    'vehicle': ['Vehicle', 'المركبة'],
    'documents': ['Documents', 'المستندات'],
    'driverProfile': ['Driver profile', 'ملف الكابتن'],
    'completed': ['Completed', 'مكتمل'],
    'orderId': ['Order', 'الطلب'],
    'newOrderAlert': ['New order nearby', 'طلب جديد قريب منك'],
    'onlineStatusChanged': ['Status updated', 'تم تحديث الحالة'],
    'earningsUpdated': ['Earnings updated', 'تم تحديث الأرباح'],
    'demoResetDriver': ['Driver demo reset', 'تم إعادة ضبط عرض الكابتن'],
    'driverName': ['Karim Mostafa', 'كريم مصطفى'],
    'driverGreeting': ['Good afternoon, Karim', 'مساء الخير يا كريم'],
    'vehMotorcycle': ['Motorcycle', 'موتوسيكل'],
    'vehCar': ['Car', 'سيارة'],
    'vehVan': ['Van', 'فان'],
    'onTheWayToCustomer': [
      'On the way to the customer',
      'في الطريق إلى العميل'
    ],
    'arrivedAtCustomer': ['Arrived at customer', 'وصلت إلى العميل'],
    'codeDemo': ['Demo code', 'الرمز التجريبي'],
    'orderDeliveredEarnings': ['+ EGP {amount}', '+ {amount} ج.م'],
    'earningsBreakdown': ['Earnings breakdown', 'تفاصيل الأرباح'],
    'basePay': ['Base pay', 'الأجر الأساسي'],
    'deliveryFees': ['Delivery fees', 'رسوم التوصيل'],
    'acceptanceValue': ['98%', '٩٨٪'],
    'onTimeValue': ['96%', '٩٦٪'],
    'activeOrderHint': [
      'Complete the current order before accepting another.',
      'أكمل الطلب الحالي قبل قبول طلب آخر.'
    ],
    'orderPickedUp': ['Order picked up', 'تم استلام الطلب'],
  };

  String t(String key) {
    final entry = _values[key];
    if (entry == null) {
      return key;
    }
    return entry[isArabic ? 1 : 0];
  }

  /// Shorthand for [t].
  String call(String key) => t(key);
}

/// Formats a number with thousands separators, e.g. `89999` -> `89,999`.
String formatNumber(num value) {
  final digits = value.round().abs().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) {
      buffer.write(',');
    }
    buffer.write(digits[i]);
  }
  return value < 0 ? '-$buffer' : buffer.toString();
}

/// The demo currency format required by the brief: `EGP 89,999`.
String formatEgp(num value) => 'EGP ${formatNumber(value)}';

/// Text direction for the active language.
TextDirection directionFor(Locale locale) {
  return locale.languageCode == 'ar' ? TextDirection.rtl : TextDirection.ltr;
}
