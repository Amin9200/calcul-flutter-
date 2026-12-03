
import 'package:flutter/material.dart';
import '../services/soa_service.dart';
import '../services/history_service.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final soap = SoapService();
  final api = HistoryService();

  String display = '0';
  String expression = '';
  String? error;

  bool busy = false;
  double? first;
  String operation = 'addition';

  final List<(String, String, bool)> ops = [
    ('+', 'addition', true),
    ('−', 'soustraction', true),
    ('×', 'multiplication', true),
    ('÷', 'division', true),
    ('xʸ', 'puissance', true),
    ('√', 'racine', false),
    ('n!', 'factorielle', false),
    ('sin', 'sinus', false),
    ('cos', 'cosinus', false),
  ];

  void digit(String s) {
    setState(() {
      display = display == '0' ? s : display + s;
    });
  }

  void select(String symbol, String op, bool binary) {
    final v = double.tryParse(display);
    if (v == null) return;

    setState(() {
      first = v;
      operation = op;
      expression = '$display $symbol';
      display = '0';
      error = null;
    });

    if (!binary) calculate(op, v, null);
  }

  Future<void> equals() async {
    final a = first;
    final b = double.tryParse(display);

    if (a != null && b != null) {
      await calculate(operation, a, b);
    }
  }

  Future<void> calculate(String op, double a, double? b) async {
    setState(() {
      busy = true;
      error = null;
    });

    const sym = {
      'addition': '+',
      'soustraction': '−',
      'multiplication': '×',
      'division': '÷',
      'puissance': '^',
      'racine': '√',
      'factorielle': '!',
      'sinus': 'sin',
      'cosinus': 'cos',
    };

    final exp = b == null
        ? '${sym[op]}($a)'
        : '$a ${sym[op]} $b';

    try {
      final value = await soap.calculate(op, a, b);

      final result = value == value.roundToDouble()
          ? value.toInt().toString()
          : value.toStringAsPrecision(10);

      await api.add(exp, result);

      if (!mounted) return;

      setState(() {
        display = result;
        expression = exp;
        first = null;
        busy = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          busy = false;
          error = '$e';
        });
      }
    }
  }

  Future<void> history() async {
    if (!mounted) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => SizedBox(
        height: MediaQuery.of(ctx).size.height * 0.7,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Historique REST',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () async {
                      try {
                        await api.clear();

                        if (ctx.mounted) {
                          Navigator.pop(ctx);
                        }

                        if (mounted) {
                          setState(() {});
                        }
                      } catch (e) {
                        if (mounted) {
                          setState(() => error = '$e');
                        }
                      }
                    },
                    icon: const Icon(Icons.delete_sweep),
                  ),
                ],
              ),
            ),
            Expanded(
              child: FutureBuilder(
                future: api.getHistory(),
                builder: (ctx, s) {
                  if (s.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (s.hasError) {
                    return Center(child: Text('${s.error}'));
                  }

                  final rows = s.data ?? [];

                  if (rows.isEmpty) {
                    return const Center(
                      child: Text('Aucun calcul'),
                    );
                  }

                  return ListView(
                    children: rows.map((r) {
                      return ListTile(
                        title: Text(r.expression),
                        subtitle: Text(
                          r.createdAt?.toLocal().toString() ?? '',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(r.result),
                            IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: () async {
                                await api.delete(r.id);

                                if (ctx.mounted) {
                                  Navigator.pop(ctx);
                                }

                                if (mounted) history();
                              },
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget key(
      String s,
      VoidCallback f, {
        bool accent = false,
      }) {
    return Material(
      color: accent
          ? const Color(0xFF40345E)
          : const Color(0xFF242431),
      borderRadius: BorderRadius.circular(17),
      child: InkWell(
        onTap: busy ? null : f,
        borderRadius: BorderRadius.circular(17),
        child: Center(
          child: Text(
            s,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: accent
                  ? const Color(0xFFD7C5FF)
                  : Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculatrice SOA'),
        actions: [
          IconButton(
            onPressed: history,
            icon: const Icon(Icons.history),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: const Color(0xFF242431),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      expression,
                      style: const TextStyle(color: Colors.white54),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      display,
                      style: const TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                    ),
                    if (busy) const LinearProgressIndicator(),
                    if (error != null)
                      Text(
                        error!,
                        style: const TextStyle(
                          color: Colors.redAccent,
                          fontSize: 12,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 4,
                  mainAxisSpacing: 9,
                  crossAxisSpacing: 9,
                  childAspectRatio: 1.2,
                  children: [
                    key(
                      'AC',
                          () => setState(() {
                        display = '0';
                        expression = '';
                        first = null;
                        error = null;
                      }),
                      accent: true,
                    ),
                    key(
                      '⌫',
                          () => setState(() {
                        display = display.length > 1
                            ? display.substring(0, display.length - 1)
                            : '0';
                      }),
                    ),
                    key('(', () => digit('(')),
                    key(')', () => digit(')')),
                    ...ops.map(
                          (o) => key(
                        o.$1,
                            () => select(o.$1, o.$2, o.$3),
                        accent: true,
                      ),
                    ),
                    key('7', () => digit('7')),
                    key('8', () => digit('8')),
                    key('9', () => digit('9')),
                    key('4', () => digit('4')),
                    key('5', () => digit('5')),
                    key('6', () => digit('6')),
                    key('1', () => digit('1')),
                    key('2', () => digit('2')),
                    key('3', () => digit('3')),
                    key('0', () => digit('0')),
                    key('.', () => digit('.')),
                    key('=', equals, accent: true),
                  ],
                ),
              ),
              const Text(
                'Calculs SOAP · Historique REST',
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
