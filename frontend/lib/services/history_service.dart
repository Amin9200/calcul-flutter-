import 'dart:convert';
import 'package:http/http.dart' as http;
class CalculationRecord {
  final int id; final String expression; final String result; final DateTime? createdAt;
  CalculationRecord({required this.id,required this.expression,required this.result,this.createdAt});
  factory CalculationRecord.fromJson(Map<String,dynamic> j)=>CalculationRecord(id:(j['id'] as num).toInt(),expression:'${j['expression']}',result:'${j['result']}',createdAt:j['createdAt']==null?null:DateTime.tryParse('${j['createdAt']}'));
}
class HistoryService {
  static const base='http://10.0.2.2:8090'; static const token='calc-demo-token';
  Map<String,String> get headers=>{'Content-Type':'application/json','Authorization':'Bearer $token'};
  Future<List<CalculationRecord>> getHistory() async {
    final r=await http.get(Uri.parse('$base/historique')).timeout(const Duration(seconds:12));
    if(r.statusCode!=200) throw Exception('REST GET HTTP ${r.statusCode}');
    return (jsonDecode(r.body) as List).map((e)=>CalculationRecord.fromJson(e)).toList();
  }
  Future<void> add(String e,String v) async {
    final r=await http.post(Uri.parse('$base/historique'),headers:headers,body:jsonEncode({'expression':e,'result':v})).timeout(const Duration(seconds:12));
    if(r.statusCode!=200&&r.statusCode!=201) throw Exception('REST POST HTTP ${r.statusCode}: ${r.body}');
  }
  Future<void> delete(int id) async { final r=await http.delete(Uri.parse('$base/historique/$id'),headers:headers); if(r.statusCode!=200) throw Exception('REST DELETE HTTP ${r.statusCode}'); }
  Future<void> clear() async { final r=await http.delete(Uri.parse('$base/historique'),headers:headers); if(r.statusCode!=200) throw Exception('REST CLEAR HTTP ${r.statusCode}'); }
}
