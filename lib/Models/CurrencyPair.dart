import 'package:flutter/material.dart';
class CurrencyPair {
  final String pairName;
  final String risk;
  final Color riskColor;
  final String recommendation;
  final Color recommendationColor;
  final String buttonText;
  final Color buttonColor;

  CurrencyPair({
    required this.pairName,
    required this.risk,
    required this.riskColor,
    required this.recommendation,
    required this.recommendationColor,
    required this.buttonText,
    required this.buttonColor,
  });
}