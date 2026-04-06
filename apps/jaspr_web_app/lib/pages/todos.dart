import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:shared/shared.dart';

import '../config/shelf_config.dart';

@client
class Todos extends StatefulComponent {
  const Todos({super.key});

  @override
  State<Todos> createState() => _TodosState();
}

class _TodosState extends State<Todos> {
  var _loading = true;
  String? _error;
  List<TodoModel> _items = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final uri = Uri.parse('${shelfBaseUrl()}/todos/');
      final response = await http.get(uri);
      if (response.statusCode != 200) {
        setState(() {
          _loading = false;
          _error = 'HTTP ${response.statusCode}';
        });
        return;
      }
      final map = jsonDecode(response.body) as Map<String, dynamic>;
      final data = map['data'] as List<dynamic>? ?? const [];
      final todos = data
          .map((e) => TodoModel.fromJson(e as Map<String, dynamic>))
          .toList();
      setState(() {
        _items = todos;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _loading = false;
        _error = e.toString();
      });
    }
  }

  @override
  Component build(BuildContext context) {
    if (_loading) {
      return section([
        h1([.text('Todos')]),
        p([.text('Loading…')]),
      ]);
    }
    if (_error != null) {
      return section([
        h1([.text('Todos')]),
        p([.text('Failed to load todos: $_error')]),
        p([
          .text('Tip: start the Shelf server with '),
          code([.text('melos run shelf:run')]),
          .text(' (default '),
          code([.text('http://localhost:8083')]),
          .text(').'),
        ]),
        button(
          attributes: {'type': 'button'},
          events: {
            'click': (_) => _load(),
          },
          [.text('Retry')],
        ),
      ]);
    }

    return section([
      h1([.text('Todos from Shelf')]),
      p([
        .text('Fetched from '),
        code([.text('${shelfBaseUrl()}/todos/')]),
      ]),
      if (_items.isEmpty)
        p([.text('No todos yet. POST to /todos to add items.')])
      else
        ul([
          for (final t in _items)
            li([
              .text('${t.completed ? "✅" : "⬜"} ${t.title}'),
            ]),
        ]),
      button(
        attributes: {'type': 'button'},
        events: {
          'click': (_) => _load(),
        },
        [.text('Refresh')],
      ),
    ]);
  }
}
