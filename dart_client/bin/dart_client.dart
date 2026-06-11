import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  var response = await http.get(
    Uri.parse('http://localhost/normalisierung/api.php')
  );

  var data = jsonDecode(response.body);

  for (var row in data) {
    print(
      'Bestellnummer: ${row["bestellnummer"]} | '
      'Kunde: ${row["KdNr"]} | '
      'Versand: ${row["versandkosten"]} € | '
      'Gesamt: ${row["gesamtkosten"]} €'
    );
  }
}