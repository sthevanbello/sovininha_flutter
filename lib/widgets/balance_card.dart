import 'package:flutter/material.dart';
import 'package:sovininha/models/balance.dart';
import 'package:sovininha/services/balance_service.dart';
import 'package:sovininha/utils/constants.dart';
import '../services/balance_service.dart';
import 'app_card.dart';

class BalanceCard extends StatefulWidget {
  final String accountId;

  const BalanceCard({super.key, required this.accountId});

  @override
  State<BalanceCard> createState() => _BalanceCardState();
}

class _BalanceCardState extends State<BalanceCard> {
  final service = BalanceService();
  late Future<Balance> balanceFuture;

  @override
  void initState() {
    super.initState();
    _loadBalance();
  }

  void _loadBalance() {
    balanceFuture = service.fetchBalance(widget.accountId);
  }

  void _refresh() {
    setState(() {
      _loadBalance();
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: _refresh,
      child: FutureBuilder<Balance>(
        future: balanceFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const CircularProgressIndicator();
          }

          if (snapshot.hasError) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.error, color: Colors.red),
                SizedBox(height: 8),
                Text('Erro ao carregar saldo'),
              ],
            );
          }

          final balance = snapshot.data!;

          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(Constants.balanceName, style: TextStyle(fontSize: 14)),
              const SizedBox(height: 8),
              Text(
                'R\$ ${balance.value.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
