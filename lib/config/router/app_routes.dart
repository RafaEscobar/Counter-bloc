import 'package:flutter/material.dart';
import 'package:flutter_bloc_test/presentation/screens/screens.dart';
import 'package:go_router/go_router.dart';

class AppRoutes {
  static RouterConfig<Object>? getGoRoutes(GlobalKey<NavigatorState> navigatorKey) {
    List<RouteBase> routes = [
      GoRoute(
        path: "/",
        builder: (BuildContext context, GoRouterState state) => HomeScreen(),
        routes: [
          GoRoute(
            path: CubitScreen.routeName,
            name: CubitScreen.routeName,
            builder: (context, state) => CubitScreen(),
          ),
          GoRoute(
            path: BlocScreen.routeName,
            name: BlocScreen.routeName,
            builder: (context, state) => BlocScreen(),
          ),
        ]
      )
    ];

    return GoRouter(
      navigatorKey: navigatorKey,
      routes: routes
    );
  }
}