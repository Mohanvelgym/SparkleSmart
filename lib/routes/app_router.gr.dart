// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [DashBoardScreen]
class DashBoardRoute extends PageRouteInfo<void> {
  const DashBoardRoute({List<PageRouteInfo>? children})
    : super(DashBoardRoute.name, initialChildren: children);

  static const String name = 'DashBoardRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const DashBoardScreen();
    },
  );
}

/// generated route for
/// [GiftBoxesSchemeScreen]
class GiftBoxesSchemeRoute extends PageRouteInfo<GiftBoxesSchemeRouteArgs> {
  GiftBoxesSchemeRoute({
    Key? key,
    required Map<String, dynamic> gift,
    List<PageRouteInfo>? children,
  }) : super(
         GiftBoxesSchemeRoute.name,
         args: GiftBoxesSchemeRouteArgs(key: key, gift: gift),
         initialChildren: children,
       );

  static const String name = 'GiftBoxesSchemeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GiftBoxesSchemeRouteArgs>();
      return GiftBoxesSchemeScreen(key: args.key, gift: args.gift);
    },
  );
}

class GiftBoxesSchemeRouteArgs {
  const GiftBoxesSchemeRouteArgs({this.key, required this.gift});

  final Key? key;

  final Map<String, dynamic> gift;

  @override
  String toString() {
    return 'GiftBoxesSchemeRouteArgs{key: $key, gift: $gift}';
  }
}

/// generated route for
/// [LoginScreen]
class LoginRoute extends PageRouteInfo<void> {
  const LoginRoute({List<PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LoginScreen();
    },
  );
}

/// generated route for
/// [ProductDetailScreen]
class ProductDetailRoute extends PageRouteInfo<ProductDetailRouteArgs> {
  ProductDetailRoute({
    Key? key,
    required Map<String, dynamic> product,
    List<PageRouteInfo>? children,
  }) : super(
         ProductDetailRoute.name,
         args: ProductDetailRouteArgs(key: key, product: product),
         initialChildren: children,
       );

  static const String name = 'ProductDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProductDetailRouteArgs>();
      return ProductDetailScreen(key: args.key, product: args.product);
    },
  );
}

class ProductDetailRouteArgs {
  const ProductDetailRouteArgs({this.key, required this.product});

  final Key? key;

  final Map<String, dynamic> product;

  @override
  String toString() {
    return 'ProductDetailRouteArgs{key: $key, product: $product}';
  }
}

/// generated route for
/// [ProductGridScreen]
class ProductGridRoute extends PageRouteInfo<ProductGridRouteArgs> {
  ProductGridRoute({
    Key? key,
    required String title,
    required List<Map<String, dynamic>> items,
    List<PageRouteInfo>? children,
  }) : super(
         ProductGridRoute.name,
         args: ProductGridRouteArgs(key: key, title: title, items: items),
         initialChildren: children,
       );

  static const String name = 'ProductGridRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProductGridRouteArgs>();
      return ProductGridScreen(
        key: args.key,
        title: args.title,
        items: args.items,
      );
    },
  );
}

class ProductGridRouteArgs {
  const ProductGridRouteArgs({
    this.key,
    required this.title,
    required this.items,
  });

  final Key? key;

  final String title;

  final List<Map<String, dynamic>> items;

  @override
  String toString() {
    return 'ProductGridRouteArgs{key: $key, title: $title, items: $items}';
  }
}

/// generated route for
/// [SignupMainScreen]
class SignupMainRoute extends PageRouteInfo<void> {
  const SignupMainRoute({List<PageRouteInfo>? children})
    : super(SignupMainRoute.name, initialChildren: children);

  static const String name = 'SignupMainRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SignupMainScreen();
    },
  );
}

/// generated route for
/// [SplashScreen]
class SplashRoute extends PageRouteInfo<void> {
  const SplashRoute({List<PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SplashScreen();
    },
  );
}
