
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Models/CurrencyPair.dart';
// En un archivo widgets/currency_card.dart


class CurrencyCard extends StatelessWidget {
  final CurrencyPair data;

  const CurrencyCard({super.key, required this.data});

  void _handleAction(BuildContext context) {
    Navigator.pushNamed(
      context, 
      '/detail',
      arguments: {
        'pairName': data.pairName,
        'action': data.buttonText
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () => _handleAction(context),
        borderRadius: BorderRadius.circular(12),
      splashColor: Colors.blue,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.pairName,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  
                  Text.rich(
                    TextSpan(
                      text: 'Riesgo: ',
                      style: const TextStyle(color: Colors.grey),
                      children: <TextSpan>[
                        TextSpan(
                          text: data.risk,
                          style: TextStyle(
                              color: data.riskColor, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),

                  Text.rich(
                    TextSpan(
                      text: 'Recomendación: ',
                      style: const TextStyle(color: Colors.grey),
                      children: <TextSpan>[
                        TextSpan(
                          text: data.recommendation,
                          style: TextStyle(
                              color: data.recommendationColor,
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),

                  GestureDetector(
                    onTap: () => _handleAction(context),
                    child: Text(
                      data.buttonText,
                      style: TextStyle(
                        color: data.buttonColor,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Container(
              width: 100,
              height: 70,
              decoration: BoxDecoration(
                color: Colors.grey.shade900,
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: const Text('Gráfico Placeholder', 
                  textAlign: TextAlign.center, 
                  style: TextStyle(color: Colors.white70, fontSize: 10)),
            ),
          ],
        ),
      ),
    ));
  }
}         
