import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:sovininha/models/balance.dart';
import 'package:sovininha/utils/constants.dart';

class BalanceService {
  Future<Balance> fetchBalance(String accountId) async {
    String uriComplete = '${Constants.UriBase}account/$accountId/balance';
    final response = await http.get(Uri.parse(uriComplete));

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return Balance.fromJson(json);
    } else {
      throw Exception('Erro ao buscar saldo');
    }
  }
}
