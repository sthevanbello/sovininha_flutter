import 'package:flutter/material.dart';
import 'package:sovininha/routes/app_routes.dart';
import 'package:sovininha/utils/constants.dart';
import 'package:sovininha/widgets/balance_card.dart';
import 'package:sovininha/widgets/home_card.dart';
import 'category_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Constants.homePage),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            BalanceCard(accountId: Constants.accountNumber),
            HomeCard(
              icon: Icons.category,
              title: Constants.categories,
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.categories);
              },
            ),
            HomeCard(
              icon: Icons.account_balance_wallet,
              title: Constants.account,
              onTap: () {
                print("Abrir tela de contas");
              },
            ),
          ],
        ),
      ),
    );
  }
}
