import 'package:coinly/constants.dart';
import 'package:flutter/material.dart';
import 'package:coinly/widgets/app_bar.dart';
import 'package:coinly/widgets/text_field_lable.dart';
import 'package:coinly/widgets/button.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:coinly/networking.dart';
import 'package:coinly/models/coin.dart';

class PriceScreen extends StatefulWidget {
  const PriceScreen({super.key});

  @override
  State<PriceScreen> createState() => _PriceScreenState();
}

class _PriceScreenState extends State<PriceScreen> {
  late final TextEditingController coinController;
  late final TextEditingController currencyController;
  late final FocusNode coinFocusNode;
  late final FocusNode currencyFocusNode;

  final List<CoinInfo> defaultCoins = [
    CoinInfo(id: 'bitcoin', name: 'Bitcoin'),
    CoinInfo(id: 'ethereum', name: 'Ethereum'),
    CoinInfo(id: 'litecoin', name: 'Litecoin'),
    CoinInfo(id: 'solana', name: 'Solana'),
  ];
  final List<String> defaultCurrenciesDisplay = ['USD', 'EUR', 'GBP', 'AED'];

  String resultText = '';
  bool isLoading = false;

  String? selectedCoin;
  String? selectedCurrency;

  String? selectedCoinId; // use this for API calls (e.g. "bitcoin")
  String? selectedCoinName;

  List<String> allCurrenciesLower = [];
  List<String> allCurrenciesDisplay = [];

  final networking = Networking();
  // coin list populated from networking (id & name)
  List<CoinInfo> coinInfos = []; // human-friendly (e.g. "Bitcoin")
  double? price;

  @override
  void initState() {
    super.initState();
    coinController = TextEditingController();
    currencyController = TextEditingController();
    coinFocusNode = FocusNode();
    currencyFocusNode = FocusNode();
    networking
        .fetchCoins()
        .then((list) {
          // `list` expected to be List<Map<String, String>> from your Networking.fetchCoins()
          setState(() {
            coinInfos = list
                .map((m) => CoinInfo(id: m['id'] ?? '', name: m['name'] ?? ''))
                .where((c) => c.id.isNotEmpty && c.name.isNotEmpty)
                .toList();
          });
        })
        .catchError((err) {
          // optional: handle error, keep coinInfos empty
          debugPrint('Failed to load coin list: $err');
        });
    networking
        .fetchSupportedVsCurrencies()
        .then((list) {
          setState(() {
            allCurrenciesLower = list.map((s) => s.toLowerCase()).toList();
            allCurrenciesDisplay = allCurrenciesLower
                .map((s) => s.toUpperCase())
                .toList();
          });
        })
        .catchError((err) {
          debugPrint('Failed to load currencies: $err');
          // fallback to defaults if needed
          if (allCurrenciesDisplay.isEmpty) {
            allCurrenciesDisplay = List.from(defaultCurrenciesDisplay);
            allCurrenciesLower = defaultCurrenciesDisplay
                .map((s) => s.toLowerCase())
                .toList();
          }
        });
  }

  @override
  void dispose() {
    coinController.dispose();
    currencyController.dispose();
    coinFocusNode.dispose();
    currencyFocusNode.dispose();
    super.dispose();
  }

  Future<void> _checkPrice() async {
    if (selectedCoin == null || selectedCurrency == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please select both coin and currency',
            style: TextStyle(
              fontSize: 15,
              fontFamily: 'satoshi',
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: appColor,
        ),
      );
      return;
    }
    setState(() {
      isLoading = true;
      resultText = '';
    });
    price = await networking.fetchCryptoPrice(selectedCoin!, selectedCurrency!);
    // TODO: Replace with your API call and format the result into resultText

    await Future.delayed(const Duration(milliseconds: 500));

    setState(() {
      isLoading = false;
      resultText =
          '1 $selectedCoin = $price ${selectedCurrency!.toUpperCase()}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: buildAppBar(context),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(30, 5, 30, 9),
            child: Column(
              children: [
                const Row(children: [TextFieldLable(lable: 'Coin')]),

                // TypeAheadField for coin (5.x API)
                TypeAheadField<CoinInfo>(
                  // we keep our own controller so text persists across rebuilds
                  controller: coinController,
                  debounceDuration: const Duration(milliseconds: 300),
                  hideOnUnfocus: true,
                  hideOnSelect: true,
                  showOnFocus: true,
                  offset: const Offset(0, 8),
                  constraints: const BoxConstraints(maxHeight: 220),
                  // build the TextField using provided controller & focusNode
                  builder: (context, providedController, providedFocusNode) {
                    return TextField(
                      controller: providedController,
                      focusNode: providedFocusNode,
                      decoration: searchDecoration.copyWith(
                        hintText: 'Search coin',
                      ),
                      keyboardType: TextInputType.text,
                    );
                  },
                  // suggestions: filter by name (case-insensitive)
                  suggestionsCallback: (pattern) {
                    final q = pattern.trim().toLowerCase();
                    if (q.isEmpty) return defaultCoins;

                    // 1) exact matches
                    final exact = coinInfos
                        .where((c) => c.name.toLowerCase() == q)
                        .toList();
                    if (exact.isNotEmpty) return exact;

                    // 2) then prefer names that start with the query
                    final starts = coinInfos
                        .where((c) => c.name.toLowerCase().startsWith(q))
                        .toList();
                    if (starts.isNotEmpty) return starts;

                    // 3) finally, fallback to substring matches
                    return coinInfos
                        .where((c) => c.name.toLowerCase().contains(q))
                        .toList();
                    // if (pattern.isEmpty) return defaultCoins;
                    // final lower = pattern.toLowerCase();
                    // return coinInfos
                    //     .where((c) => c.name.toLowerCase().contains(lower))
                    //     .toList();
                  },
                  // suggestion row
                  itemBuilder: (context, CoinInfo suggestion) {
                    return ListTile(
                      title: Text(suggestion.name),
                      // subtitle: Text(
                      //   suggestion.id,
                      //   style: const TextStyle(fontSize: 12,fontFamily: 'satoshi'),
                      // ),
                    );
                  },
                  // when selected: store id + name and update text field
                  onSelected: (CoinInfo suggestion) {
                    setState(() {
                      selectedCoinId = suggestion.id;
                      selectedCoinName = suggestion.name;
                      selectedCoin = selectedCoinId;
                    });
                    print(selectedCoin);
                    // show name in input
                    coinController.text = suggestion.name;
                    coinController.selection = TextSelection.fromPosition(
                      TextPosition(offset: coinController.text.length),
                    );
                    debugPrint(
                      'Selected coinName: $selectedCoinName, coinId: $selectedCoinId',
                    );
                  },
                  decorationBuilder: (context, child) {
                    return Material(
                      elevation: 6,
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      child: child,
                    );
                  },
                  emptyBuilder: (context) => const Padding(
                    padding: EdgeInsets.all(12),
                    child: Text('No coins found'),
                  ),
                  loadingBuilder: (context) => const Padding(
                    padding: EdgeInsets.all(12),
                    child: CircularProgressIndicator(),
                  ),
                ),
                const SizedBox(height: 20),
                const Row(children: [TextFieldLable(lable: 'Currency')]),
                TypeAheadField<String>(
                  controller: currencyController,
                  debounceDuration: const Duration(milliseconds: 300),
                  hideOnUnfocus: true,
                  hideOnSelect: true,
                  showOnFocus: true,
                  offset: const Offset(0, 8),
                  constraints: const BoxConstraints(maxHeight: 200),
                  builder: (context, providedController, providedFocusNode) {
                    return TextField(
                      controller: providedController,
                      focusNode: providedFocusNode,
                      decoration: searchDecoration.copyWith(
                        hintText: 'Search currency',
                      ),
                      keyboardType: TextInputType.text,
                    );
                  },
                  suggestionsCallback: (pattern) {
                    if (pattern.isEmpty) {
                      return defaultCurrenciesDisplay;
                      // show default popular currencies if available
                      // return allCurrenciesDisplay.isNotEmpty ? allCurrenciesDisplay.take(10).toList() : defaultCurrenciesDisplay;
                    }
                    final lower = pattern.toLowerCase();
                    // filter on display list by lowercased values
                    return allCurrenciesDisplay
                        .where((c) => c.toLowerCase().contains(lower))
                        .toList();
                  },
                  itemBuilder: (context, String suggestion) {
                    return ListTile(title: Text(suggestion));
                  },
                  onSelected: (String suggestion) {
                    setState(() {
                      selectedCurrency = suggestion
                          .toLowerCase(); // store lowercase for API
                    });
                    currencyController.text = suggestion;
                    currencyController.selection = TextSelection.fromPosition(
                      TextPosition(offset: currencyController.text.length),
                    );
                    debugPrint('Selected currency: $selectedCurrency');
                  },
                  decorationBuilder: (context, child) {
                    return Material(
                      elevation: 6,
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      child: child,
                    );
                  },
                  emptyBuilder: (context) => const Padding(
                    padding: EdgeInsets.all(12),
                    child: Text('No currencies found'),
                  ),
                ),

                // TypeAheadField for currency
                // TypeAheadField<String>(
                //   controller: currencyController,
                //   debounceDuration: const Duration(milliseconds: 300),
                //   hideOnUnfocus: true,
                //   hideOnSelect: true,
                //   showOnFocus: true,
                //   offset: const Offset(0, 8),
                //   constraints: const BoxConstraints(maxHeight: 200),
                //   builder: (context, providedController, providedFocusNode) {
                //     return TextField(
                //       controller: providedController,
                //       focusNode: providedFocusNode,
                //       decoration: searchDecoration,
                //       keyboardType: TextInputType.text,
                //     );
                //   },
                //   suggestionsCallback: (pattern) {
                //     if (pattern.isEmpty) return currencies;
                //     return currencies
                //         .where(
                //           (c) =>
                //               c.toLowerCase().contains(pattern.toLowerCase()),
                //         )
                //         .toList();
                //   },
                //   itemBuilder: (context, String suggestion) {
                //     return ListTile(title: Text(suggestion));
                //   },
                //   onSelected: (String suggestion) {
                //     selectedCurrency = suggestion;
                //     currencyController.text = suggestion;
                //     currencyController.selection = TextSelection.fromPosition(
                //       TextPosition(offset: currencyController.text.length),
                //     );
                //     debugPrint('Selected currency: $selectedCurrency');
                //   },
                //   decorationBuilder: (context, child) {
                //     return Material(
                //       elevation: 6,
                //       color: Colors.white,
                //       borderRadius: BorderRadius.circular(10),
                //       child: child,
                //     );
                //   },
                //   emptyBuilder: (context) => const Padding(
                //     padding: EdgeInsets.all(12),
                //     child: Text('No currencies found'),
                //   ),
                // ),
                Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(0, 15, 0, 15),
                        child: Container(
                          height: 300,
                          decoration: BoxDecoration(
                            color: appColor,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Column(
                            children: [
                              const SizedBox(height: 18),
                              const Text(
                                'Result',
                                style: TextStyle(
                                  color: Color.fromARGB(255, 206, 201, 201),
                                  fontFamily: 'satoshi',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 25,
                                ),
                              ),
                              const SizedBox(height: 40),
                              if (isLoading) const CircularProgressIndicator(),
                              const SizedBox(height: 20),
                              Flexible(
                                child: Text(
                                  resultText,
                                  // resultText.isEmpty ? '---' :
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontFamily: 'satoshi',
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 20),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Hero(
                  tag: 'pricebutton',
                  child: Button(name: 'Check Price', action: _checkPrice),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

















// import 'package:coinly/constants.dart';
// import 'package:flutter/material.dart';
// import 'package:coinly/widgets/app_bar.dart';
// import 'package:coinly/widgets/text_field_lable.dart';
// import 'package:coinly/widgets/button.dart';

// class PriceScreen extends StatelessWidget {
//   const PriceScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     List<String> coins = ['BTC', 'ETH', 'LTC'];
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: buildAppBar(context),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: EdgeInsetsGeometry.fromLTRB(30, 5, 30, 9),
//             child: Column(
//               children: [
//                 Row(children: [TextFieldLable(lable: 'Coin')]),
//                 TextField(
//                   decoration: searchDecoration,
//                   ),
//                 SizedBox(height: 20),
//                 Row(children: [TextFieldLable(lable: 'Currency')]),
//                 TextField(decoration: searchDecoration),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Padding(
//                         padding: EdgeInsetsGeometry.fromLTRB(0, 15, 0, 15),
//                         child: Container(
//                           height: 300,
//                           decoration: BoxDecoration(
//                             color: appColor,
//                             borderRadius: BorderRadius.circular(15),
//                           ),
//                           child: Column(
//                             children: [
//                               SizedBox(height: 18),
//                               Text(
//                                 'Result',
//                                 style: TextStyle(
//                                   color: const Color.fromARGB(255, 206, 201, 201),
//                                   fontFamily: 'satoshi',
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 25,
//                                 ),
//                               ),
//                               SizedBox(height: 80),
//                               Flexible(
//                                 child: Text(
//                                   '1 BTC = 111,000 USD',
//                                   // '',
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 28,
//                                     fontFamily: 'satoshi',
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 Hero(
//                   tag: 'pricebutton',
//                   child: Button(name: 'Check Price', action: () {}),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }



// // DropdownMenu(dropdownMenuEntries: coins.map<DropdownMenuEntry<String>>((String value) {
// //                               return DropdownMenuEntry<String>(
// //                                 value: value,
// //                                 label: value,
// //                               );
// //                             })
// //                             .toList(),);

// // Expanded(
//             //   child: Row(
//             //     mainAxisAlignment: MainAxisAlignment.center,
//             //     children: [
//             //       Expanded(
//             //         child: Padding(
//             //           padding: const EdgeInsets.all(10.0),
//             //           child: Container(
//             //             decoration: BoxDecoration(
//             //               color: appColor,
//             //               borderRadius: BorderRadius.circular(25),
//             //             ),
//             //           ),
//             //         ),
//             //       ),
//             //     ],
//             //   ),
//             // ),
