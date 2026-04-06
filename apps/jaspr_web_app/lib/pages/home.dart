import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/counter.dart';

@client
class Home extends StatefulComponent {
  const Home({super.key});

  @override
  State<Home> createState() => HomeState();
}

class HomeState extends State<Home> {
  @override
  Component build(BuildContext context) {
    return section([
      h1([.text('Monorepo home')]),
      p([
        .text(
          'This Jaspr site uses server-side rendering with multi-page routing. '
          'Open the Todos page to load data from the Shelf API.',
        ),
      ]),
      div(styles: Styles(height: 24.px), []),
      const Counter(),
    ]);
  }
}
