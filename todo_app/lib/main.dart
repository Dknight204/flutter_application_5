import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
 
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => TodoProvider(),
      child: const MyApp(),
    ),
  );
}
 
class Todo {
  String title;
  bool done;
  Todo(this.title, {this.done = false});
}
 
class TodoProvider extends ChangeNotifier {
  final List<Todo> todos = [];
  bool isDark = false;
 
  void addTodo(String title) {
    todos.insert(0, Todo(title));
    notifyListeners();
  }
 
  void toggleTodo(Todo todo) {
    todo.done = !todo.done;
    notifyListeners();
  }
 
  void deleteTodo(Todo todo) {
    todos.remove(todo);
    notifyListeners();
  }
 
  void toggleTheme() {
    isDark = !isDark;
    notifyListeners();
  }
}
 
class MyApp extends StatelessWidget {
  const MyApp({super.key});
 
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TodoProvider>();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Todo App',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      themeMode: provider.isDark ? ThemeMode.dark : ThemeMode.light,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/add': (context) => const AddScreen(),
      },
    );
  }
}
 
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
 
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TodoProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Todos'),
        actions: [
          IconButton(
            icon: Icon(provider.isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => context.read<TodoProvider>().toggleTheme(),
          ),
        ],
      ),
      body: provider.todos.isEmpty
          ? const Center(child: Text('No todos yet. Tap + to add one!'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: provider.todos.length,
              itemBuilder: (context, index) {
                final todo = provider.todos[index];
                return TodoTile(key: ObjectKey(todo), todo: todo);
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/add'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
 
class TodoTile extends StatelessWidget {
  final Todo todo;
  const TodoTile({super.key, required this.todo});
 
  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 500),
      builder: (context, value, child) => Opacity(opacity: value, child: child),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: todo.done
              ? Colors.green.withAlpha(60)
              : Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListTile(
          leading: Checkbox(
            value: todo.done,
            onChanged: (value) => context.read<TodoProvider>().toggleTodo(todo),
          ),
          title: Text(
            todo.title,
            style: TextStyle(
              decoration: todo.done ? TextDecoration.lineThrough : null,
            ),
          ),
          trailing: IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => context.read<TodoProvider>().deleteTodo(todo),
          ),
        ),
      ),
    );
  }
}
 
class AddScreen extends StatefulWidget {
  const AddScreen({super.key});
 
  @override
  State<AddScreen> createState() => _AddScreenState();
}
 
class _AddScreenState extends State<AddScreen> {
  final controller = TextEditingController();
 
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
 
  void save() {
    if (controller.text.trim().isEmpty) return;
    context.read<TodoProvider>().addTodo(controller.text.trim());
    Navigator.pop(context);
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Todo')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'What needs doing?',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(onPressed: save, child: const Text('Save')),
            ),
          ],
        ),
      ),
    );
  }
}
 