// import 'package:flutter/material.dart';
//
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//
//   double _elevation = 6;
//   double _toolbarHeight = 70;
//   bool _rounded = true;
//   Color _shadowColor = Colors.black;
//
//   void _showMessage(String message) {
//     print(message);
//     ScaffoldMessenger.of(context).hideCurrentSnackBar();
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         duration: const Duration(seconds: 1),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//
//       drawer: Drawer(
//         child: ListView(
//           children: const [
//             DrawerHeader(
//               decoration: BoxDecoration(color: Colors.deepPurple),
//               child: Text(
//                 'My Store',
//                 style: TextStyle(color: Colors.white, fontSize: 24),
//               ),
//             ),
//             ListTile(leading: Icon(Icons.home), title: Text('Home')),
//             ListTile(leading: Icon(Icons.shopping_bag), title: Text('Orders')),
//             ListTile(leading: Icon(Icons.settings), title: Text('Settings')),
//           ],
//         ),
//       ),
//
//       appBar: AppBar(
//         // 1. Title & alignment
//         title: const Text(
//           'My Store',
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//             fontSize: 22,
//             letterSpacing: 0.5,
//           ),
//         ),
//         centerTitle: true,
//
//         leading: Builder(
//           builder: (context) => IconButton(
//             icon: const Icon(Icons.menu),
//             tooltip: 'Menu',
//             onPressed: () {
//               _showMessage('Menu clicked');
//               Scaffold.of(context).openDrawer();
//             },
//           ),
//         ),
//
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.search),
//             tooltip: 'Search',
//             onPressed: () => _showMessage('Search clicked'),
//           ),
//           IconButton(
//             icon: const Icon(Icons.notifications),
//             tooltip: 'Notifications',
//             onPressed: () => _showMessage('Notifications clicked'),
//           ),
//         ],
//
//         backgroundColor: Colors.deepPurple,
//         foregroundColor: Colors.white,
//         iconTheme: const IconThemeData(color: Colors.white),
//         actionsIconTheme: const IconThemeData(color: Colors.white),
//         elevation: _elevation,
//         scrolledUnderElevation: _elevation,
//         shadowColor: _shadowColor,
//         surfaceTintColor: Colors.transparent,
//
//         toolbarHeight: _toolbarHeight,
//         shape: _rounded
//             ? const RoundedRectangleBorder(
//                 borderRadius: BorderRadius.vertical(
//                   bottom: Radius.circular(24),
//                 ),
//               )
//             : null,
//       ),
//
//       body: ListView(
//         padding: const EdgeInsets.all(16),
//         children: [
//           const Text(
//             'AppBar Experiment Panel',
//             style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 4),
//           const Text('Neeche ki controls se AppBar ko live change karke dekho.'),
//           const SizedBox(height: 20),
//
//           Text('Elevation: ${_elevation.toStringAsFixed(0)}'),
//           Slider(
//             value: _elevation,
//             min: 0,
//             max: 16,
//             divisions: 16,
//             label: _elevation.toStringAsFixed(0),
//             onChanged: (v) => setState(() => _elevation = v),
//           ),
//
//           Text('Toolbar height: ${_toolbarHeight.toStringAsFixed(0)}'),
//           Slider(
//             value: _toolbarHeight,
//             min: 56,
//             max: 120,
//             divisions: 16,
//             label: _toolbarHeight.toStringAsFixed(0),
//             onChanged: (v) => setState(() => _toolbarHeight = v),
//           ),
//
//           SwitchListTile(
//             title: const Text('Rounded bottom corners (shape)'),
//             value: _rounded,
//             onChanged: (v) => setState(() => _rounded = v),
//           ),
//
//           const SizedBox(height: 8),
//           const Text('Shadow color:'),
//           const SizedBox(height: 8),
//           Wrap(
//             spacing: 12,
//             children: [
//               for (final c in [
//                 Colors.black,
//                 Colors.deepPurple,
//                 Colors.red,
//                 Colors.orange,
//               ])
//                 GestureDetector(
//                   onTap: () => setState(() => _shadowColor = c),
//                   child: CircleAvatar(
//                     backgroundColor: c,
//                     radius: 18,
//                     child: _shadowColor == c
//                         ? const Icon(Icons.check, color: Colors.white)
//                         : null,
//                   ),
//                 ),
//             ],
//           ),
//
//           const SizedBox(height: 24),
//           for (var i = 1; i <= 8; i++)
//             Card(
//               child: ListTile(
//                 leading: const Icon(Icons.shopping_cart),
//                 title: Text('Product $i'),
//                 subtitle: const Text('Scroll karke AppBar ka shadow dekho'),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double _elevation = 6;
  double _toolbarHeight = 70;
  bool _rounded = true;
  Color _shadowColor = Colors.black;

  String _dropdownValue = 'Small';

  void _showMessage(String message) {
    print(message);
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  Widget _heading(String text) => Padding(
        padding: const EdgeInsets.only(top: 24, bottom: 8),
        child: Text(
          text,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          children: const [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.deepPurple),
              child: Text(
                'My Store',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(leading: Icon(Icons.home), title: Text('Home')),
            ListTile(leading: Icon(Icons.shopping_bag), title: Text('Orders')),
            ListTile(leading: Icon(Icons.settings), title: Text('Settings')),
          ],
        ),
      ),
      appBar: AppBar(
        title: const Text(
          'My Store',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            tooltip: 'Menu',
            onPressed: () {
              _showMessage('Menu clicked');
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Search',
            onPressed: () => _showMessage('Search clicked'),
          ),
          IconButton(
            icon: const Icon(Icons.notifications),
            tooltip: 'Notifications',
            onPressed: () => _showMessage('Notifications clicked'),
          ),
        ],
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.white),
        actionsIconTheme: const IconThemeData(color: Colors.white),
        elevation: _elevation,
        scrolledUnderElevation: _elevation,
        shadowColor: _shadowColor,
        surfaceTintColor: Colors.transparent,
        toolbarHeight: _toolbarHeight,
        shape: _rounded
            ? const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(24),
                ),
              )
            : null,
      ),
      body: Stack(
        children: [
          // Layer 1 (sab se neeche): assets wali background image
          Positioned.fill(
            child: Image.asset(
              'assets/images/sample.jpg',
              fit: BoxFit.cover, // poori screen bharne ke liye
              errorBuilder: (context, error, stack) => Container(
                color: Colors.grey.shade300,
                child: const Center(
                  child: Text('assets/images/sample.jpg nahi mili'),
                ),
              ),
            ),
          ),

          // Layer 2: halka safed parda, taake text image par saaf parha jaye
          Positioned.fill(
            child: Container(color: const Color.fromRGBO(255, 255, 255, 0.55)),
          ),

          // Layer 3 (sab se upar): scroll hone wala poora content
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text(
                'AppBar Experiment Panel',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              const Text(
                  'Neeche ki controls se AppBar ko live change karke dekho.'),
              const SizedBox(height: 20),

              Text('Elevation: ${_elevation.toStringAsFixed(0)}'),
              Slider(
                value: _elevation,
                min: 0,
                max: 16,
                divisions: 16,
                label: _elevation.toStringAsFixed(0),
                onChanged: (v) => setState(() => _elevation = v),
              ),

              Text('Toolbar height: ${_toolbarHeight.toStringAsFixed(0)}'),
              Slider(
                value: _toolbarHeight,
                min: 56,
                max: 120,
                divisions: 16,
                label: _toolbarHeight.toStringAsFixed(0),
                onChanged: (v) => setState(() => _toolbarHeight = v),
              ),

              TextField(),
              TextFormField(),

              SpinKitRotatingCircle(
                color: Colors.deepPurple, // ← ye zaroori hai
                size: 50.0,
              ),

              SwitchListTile(
                title: const Text('Rounded bottom corners (shape)'),
                value: _rounded,
                onChanged: (v) => setState(() => _rounded = v),
              ),

              const SizedBox(height: 8),
              const Text('Shadow color:'),
              const SizedBox(height: 8),
              Wrap(
                spacing: 12,
                children: [
                  for (final c in [
                    Colors.black,
                    Colors.deepPurple,
                    Colors.red,
                    Colors.orange,
                  ])
                    GestureDetector(
                      onTap: () => setState(() => _shadowColor = c),
                      child: CircleAvatar(
                        backgroundColor: c,
                        radius: 18,
                        child: _shadowColor == c
                            ? const Icon(Icons.check, color: Colors.white)
                            : null,
                      ),
                    ),
                ],
              ),

              _heading('1. Buttons ki types'),

              // ElevatedButton: uthi hui (shadow wali) button. Main action ke liye.
              ElevatedButton(
                onPressed: () => _showMessage('ElevatedButton clicked'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple, // button ka rang
                  foregroundColor: Colors.white, // text/icon ka rang
                  elevation: 8, // shadow ki height
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('ElevatedButton'),
              ),
              const SizedBox(height: 8),

              // ElevatedButton.icon: text ke sath icon
              ElevatedButton.icon(
                onPressed: () => _showMessage('ElevatedButton.icon clicked'),
                icon: const Icon(Icons.shopping_cart),
                label: const Text('Add to cart'),
              ),
              const SizedBox(height: 8),

              // FilledButton: Material 3 ki solid button
              FilledButton(
                onPressed: () => _showMessage('FilledButton clicked'),
                child: const Text('FilledButton'),
              ),
              const SizedBox(height: 8),

              // FilledButton.tonal: halke rang wali filled button
              FilledButton.tonal(
                onPressed: () => _showMessage('FilledButton.tonal clicked'),
                child: const Text('FilledButton.tonal'),
              ),
              const SizedBox(height: 8),

              // OutlinedButton: sirf border wali button, andar se khali
              OutlinedButton(
                onPressed: () => _showMessage('OutlinedButton clicked'),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.deepPurple, width: 2),
                ),
                child: const Text('OutlinedButton'),
              ),
              const SizedBox(height: 8),

              // TextButton: sirf text, na border na background
              TextButton(
                onPressed: () => _showMessage('TextButton clicked'),
                child: const Text('TextButton'),
              ),
              const SizedBox(height: 8),

              // Disabled button: onPressed null ho to button disable ho jata hai
              const ElevatedButton(
                onPressed: null,
                child: Text('Disabled Button'),
              ),
              const SizedBox(height: 8),

              // IconButton aur FloatingActionButton ek row mein
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.favorite),
                    color: Colors.red,
                    tooltip: 'Favorite',
                    onPressed: () => _showMessage('IconButton clicked'),
                  ),
                  const SizedBox(width: 12),
                  // FloatingActionButton: gol floating button (mini = chota size)
                  FloatingActionButton(
                    mini: true,
                    heroTag:
                        'fab_mini', // ek screen par kai FAB hon to unique tag zaroori
                    onPressed: () =>
                        _showMessage('FloatingActionButton clicked'),
                    child: const Icon(Icons.add),
                  ),
                  const SizedBox(width: 12),
                  // FloatingActionButton.extended: text wala FAB
                  FloatingActionButton.extended(
                    heroTag: 'fab_ext',
                    onPressed: () => _showMessage('FAB.extended clicked'),
                    icon: const Icon(Icons.edit),
                    label: const Text('Edit'),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // PopupMenuButton: click par menu khulta hai
              PopupMenuButton<String>(
                onSelected: (v) => _showMessage('Popup: $v'),
                itemBuilder: (context) => const [
                  PopupMenuItem(value: 'Edit', child: Text('Edit')),
                  PopupMenuItem(value: 'Delete', child: Text('Delete')),
                ],
                child: const Chip(label: Text('PopupMenuButton (tap me)')),
              ),
              const SizedBox(height: 8),

              // DropdownButton: list mein se ek value select karna
              DropdownButton<String>(
                value: _dropdownValue,
                items: ['Small', 'Medium', 'Large']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) {
                  setState(() => _dropdownValue = v!);
                  _showMessage('Dropdown: $v');
                },
              ),
              const SizedBox(height: 16),

              GestureDetector(
                onTap: () => _showMessage('GestureDetector: tap'),
                onDoubleTap: () => _showMessage('GestureDetector: double tap'),
                onLongPress: () => _showMessage('GestureDetector: long press'),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child:
                        Text('GestureDetector (tap / double tap / long press)'),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              Material(
                color: Colors.teal.shade100,
                borderRadius: BorderRadius.circular(12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12), // ripple ka shape
                  splashColor: Colors.teal, // ripple ka rang
                  onTap: () => _showMessage('InkWell: tap'),
                  onLongPress: () => _showMessage('InkWell: long press'),
                  child: const Padding(
                    padding: EdgeInsets.all(16),
                    child:
                        Center(child: Text('InkWell (ripple effect ke sath)')),
                  ),
                ),
              ),

              _heading('2. Images'),

              const Text('Network Image (internet se):'),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(16), // image ke corners gol
                child: Image.network(
                  'https://picsum.photos/600/300',
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return const SizedBox(
                      height: 180,
                      child: Center(child: CircularProgressIndicator()),
                    );
                  },
                  errorBuilder: (context, error, stack) => const SizedBox(
                    height: 180,
                    child: Center(child: Icon(Icons.broken_image, size: 48)),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              for (var i = 1; i <= 8; i++)
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.shopping_cart),
                    title: Text('Product $i'),
                    subtitle: const Text('Scroll karke AppBar ka shadow dekho'),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
