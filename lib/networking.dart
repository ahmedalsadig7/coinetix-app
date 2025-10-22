import 'package:http/http.dart' as http;
import 'dart:convert';

class Networking {
  double? price;

  Future<List<Map<String, String>>> fetchCoins() async {
    final url = Uri.parse('https://api.coingecko.com/api/v3/coins/list');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      // Return both id and name so you can show name but use id in API call
      return data.map<Map<String, String>>((coin) {
        return {'id': coin['id'] as String, 'name': coin['name'] as String};
      }).toList();
    } else {
      throw Exception('Failed to load coins');
    }
  }

  Future<List<String>> fetchSupportedVsCurrencies() async {
    final url = Uri.parse(
      'https://api.coingecko.com/api/v3/simple/supported_vs_currencies',
    );
    final res = await http.get(url);
    if (res.statusCode != 200){
      throw Exception('Failed to load supported currencies');
    }
    final List<dynamic> data = json.decode(res.body);
    // returns lowercase currency codes like ['usd','eur','btc', ...]
    return data.cast<String>();
  }

  Future<double?> fetchCryptoPrice(String coin, String currency) async {
    String lowerCurrency = currency.toLowerCase();
    final url = Uri.parse(
      'https://api.coingecko.com/api/v3/simple/price?ids=$coin&vs_currencies=$lowerCurrency&x_cg_demo_api_key=CG-YGWWUgYGn8UFgBku6HSZDmGR',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print(data);
      price = (data[coin][lowerCurrency] as num).toDouble();
      return price!;
    } else {
      print('Error ${response.statusCode}: ${response.body}');
      return null;
    }
  }
}
