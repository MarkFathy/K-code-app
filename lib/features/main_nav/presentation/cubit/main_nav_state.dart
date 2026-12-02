import 'package:equatable/equatable.dart';

enum MainNavTab { home, categories, wishlist, cart, profile }

class MainNavState extends Equatable {
  final MainNavTab currentTab;
  final int cartItemCount;

  const MainNavState({
    this.currentTab = MainNavTab.home,
    this.cartItemCount = 2,
  });

  MainNavState copyWith({
    MainNavTab? currentTab,
    int? cartItemCount,
  }) {
    return MainNavState(
      currentTab: currentTab ?? this.currentTab,
      cartItemCount: cartItemCount ?? this.cartItemCount,
    );
  }

  @override
  List<Object?> get props => [currentTab, cartItemCount];
}
