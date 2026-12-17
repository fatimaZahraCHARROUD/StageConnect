import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color coral = Color(0xFFF0714F);
  static const Color ink = Color(0xFF121216);
  static const Color slate = Color(0xFF94A3B8);
  static const Color peach = Color(0xFFFCE6DC);
  static const Color ivory = Color(0xFFFAF7F2);
  static const Color white = Color(0xFFFFFFFF);

  static const Color success = Color(0xFF34A853);
  static const Color info = Color(0xFF4285F4);
  static const Color error = Color(0xFFE5484D);

  static const Color successLight = Color(0xFFE3F4E7);
  static const Color infoLight = Color(0xFFE3EDFD);
  static const Color errorLight = Color(0xFFFDE4E4);

  static const Color border = Color(0xFFEDEDF2);

  static const Color orange = coral;
  static const Color orangeClair = peach;
  static const Color fond = ivory;
  static const Color blanc = white;
  static const Color texte = ink;
  static const Color texteGris = slate;
  static const Color bordure = border;
}

class AppFonts {
  AppFonts._();

  static const String inter = 'Inter';

  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
}

class AppTextStyles {
  AppTextStyles._();

  static const TextStyle screenTitle = TextStyle(
    fontFamily: AppFonts.inter,
    fontSize: 30,
    fontWeight: AppFonts.bold,
    color: AppColors.ink,
  );

  static const TextStyle dashboardTitle = TextStyle(
    fontFamily: AppFonts.inter,
    fontSize: 28,
    fontWeight: AppFonts.bold,
    color: AppColors.ink,
  );

  static const TextStyle subtitle = TextStyle(
    fontFamily: AppFonts.inter,
    fontSize: 24,
    fontWeight: AppFonts.bold,
    color: AppColors.ink,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontFamily: AppFonts.inter,
    fontSize: 20,
    fontWeight: AppFonts.bold,
    color: AppColors.ink,
  );

  static const TextStyle body = TextStyle(
    fontFamily: AppFonts.inter,
    fontSize: 15,
    fontWeight: AppFonts.regular,
    color: AppColors.ink,
  );

  static const TextStyle label = TextStyle(
    fontFamily: AppFonts.inter,
    fontSize: 14,
    fontWeight: AppFonts.semiBold,
    color: AppColors.ink,
  );

  static const TextStyle help = TextStyle(
    fontFamily: AppFonts.inter,
    fontSize: 13,
    fontWeight: AppFonts.regular,
    color: AppColors.slate,
  );

  static const TextStyle nav = TextStyle(
    fontFamily: AppFonts.inter,
    fontSize: 11,
    fontWeight: AppFonts.medium,
    color: AppColors.slate,
  );

  static const TextStyle button = TextStyle(
    fontFamily: AppFonts.inter,
    fontSize: 15,
    fontWeight: AppFonts.bold,
    color: AppColors.white,
  );
}

class AppSpacing {
  AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double section = 32;

  static const EdgeInsets screen = EdgeInsets.fromLTRB(24, 24, 24, 56);
  static const EdgeInsets card = EdgeInsets.symmetric(
    horizontal: 24,
    vertical: 20,
  );
  static const EdgeInsets kpiCard = EdgeInsets.all(20);
  static const EdgeInsets heroCard = EdgeInsets.all(24);
  static const EdgeInsets button = EdgeInsets.symmetric(
    horizontal: 24,
    vertical: 20,
  );
  static const EdgeInsets field = EdgeInsets.symmetric(
    horizontal: 20,
    vertical: 18,
  );
  static const EdgeInsets badge = EdgeInsets.symmetric(
    horizontal: 16,
    vertical: 6,
  );
  static const EdgeInsets navBar = EdgeInsets.symmetric(
    horizontal: 16,
    vertical: 12,
  );
}

class AppRadius {
  AppRadius._();

  static const double pill = 9999;
  static const double field = 20;
  static const double card = 24;
  static const double nav = 32;

  static const BorderRadius pillBR = BorderRadius.all(Radius.circular(pill));
  static const BorderRadius fieldBR = BorderRadius.all(Radius.circular(field));
  static const BorderRadius cardBR = BorderRadius.all(Radius.circular(card));
  static const BorderRadius navBR = BorderRadius.all(Radius.circular(nav));
}

class AppSizes {
  AppSizes._();

  static const double mobileWidth = 402;
  static const double contentWidth = 354;
  static const double contentWidthWide = 362;

  static const double buttonHeight = 64;
  static const double fieldHeight = 56.5;
  static const double badgeHeight = 32;
  static const double navHeight = 89;
  static const double heroHeight = 180;
  static const double navMargin = 20;
  static const double backButton = 48;
  static const double fab = 64;
}

class AppShadows {
  AppShadows._();

  static const List<BoxShadow> soft = [
    BoxShadow(color: Color(0x0F121216), blurRadius: 24, offset: Offset(0, 8)),
  ];

  static const List<BoxShadow> strong = [
    BoxShadow(color: Color(0x29121216), blurRadius: 24, offset: Offset(0, 10)),
  ];
}
