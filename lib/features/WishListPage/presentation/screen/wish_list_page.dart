import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../app/asset_paths.dart';
import '../../../../shared/presentation/providers/main_nav_bar_provider.dart';
import '../../../SplashScreen/presentation/widget/app_logo.dart';
import '../../data/models/wish_list_model.dart';
import '../provider/wish_list_provider.dart';


class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  List<WishlistModel>? items;

  @override
  initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_)  {
      items =  context.read<WishlistProvider>().allWishlistItems;
    });

  }

  @override
  Widget build(BuildContext context) {
    // এখানে context.watch ব্যবহার করতে হবে যাতে লিস্ট আপডেট হলে UI পরিবর্তন হয়
    final wishlistProvider = context.watch<WishlistProvider>();

    final items =  wishlistProvider.allWishlistItems;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult:(bool canPop, dynamic result)async{
        if (canPop) {
          return;
        } else {
          context.read<MainNavBarProvider>().backToHome();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Wishlist'),
          centerTitle: true,
          leading: IconButton(
            onPressed: () => context.read<MainNavBarProvider>().backToHome(),
            icon: const Icon(Icons.arrow_back_ios_sharp, color: Colors.white),
          ),
        ),
        body: items.isEmpty
            ?  Expanded(
              child: Center(
              child: AppLogo(assetImage: AssetPaths.emptyWishListPng, width: 252, height: 164,)
                    ),
            )
            : ListView.builder(
          itemCount: items.length,
          padding: const EdgeInsets.all(16),
          itemBuilder: (context, index) {
            final movie = items[index];
            return Card(
              color: const Color(0xFF242A32),
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(movie.posterUrl, width: 50, height: 70, fit: BoxFit.fill),
                ),
                title: Text(movie.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                subtitle: Text("${movie.year} | ${movie.genre}", style: const TextStyle(color: Colors.white70)),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.star, color: Colors.orange, size: 16),
                    Text(movie.rating, style: const TextStyle(color: Colors.orange)),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.redAccent),
                      onPressed: () => wishlistProvider.toggleWishlist(movie),
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}