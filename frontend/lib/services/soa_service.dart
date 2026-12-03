
import 'package:http/http.dart' as http;

class SoapService {
  static const String endpoint =
      'http://10.0.2.2:8090/soap/CalculatriceService';

  static const String namespace =
      'http://soap.calculator.soa.tn/';

  Future<double> calculate(String op, double a, [double? b]) async {
    final String params;

    switch (op) {
      case 'addition':
      case 'soustraction':
      case 'multiplication':
      case 'division':
      case 'puissance':
        params = '''
          <arg0 xmlns="">$a</arg0>
          <arg1 xmlns="">${b ?? 0}</arg1>
        ''';
        break;

      case 'racine':
      case 'factorielle':
      case 'sinus':
      case 'cosinus':
        params = '''
          <arg0 xmlns="">$a</arg0>
        ''';
        break;

      default:
        throw Exception('Opération inconnue : $op');
    }

    final String xml = '''
<?xml version="1.0" encoding="UTF-8"?>
<soap:Envelope
    xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <$op xmlns="$namespace">
      $params
    </$op>
  </soap:Body>
</soap:Envelope>
''';

    final response = await http
        .post(
      Uri.parse(endpoint),
      headers: {
        'Content-Type': 'text/xml; charset=utf-8',
        'SOAPAction': '""',
      },
      body: xml,
    )
        .timeout(const Duration(seconds: 15));

    // Vérifier les erreurs SOAP
    final fault = RegExp(
      r'<(?:\w+:)?faultstring[^>]*>(.*?)</(?:\w+:)?faultstring>',
      dotAll: true,
    ).firstMatch(response.body);

    if (fault != null) {
      throw Exception(fault.group(1));
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('SOAP HTTP ${response.statusCode}');
    }

    // Extraire la valeur retournée par SOAP
    final match = RegExp(
      r'<(?:\w+:)?return[^>]*>(.*?)</(?:\w+:)?return>',
      dotAll: true,
    ).firstMatch(response.body);

    final value = match == null
        ? null
        : double.tryParse(match.group(1)!.trim());

    if (value == null || !value.isFinite) {
      throw Exception('Réponse SOAP invalide : ${response.body}');
    }

    return value;
  }
}
