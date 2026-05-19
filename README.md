# 📱 Flutter — Session 9 : Counter App

---

## 🔧 Installation de Flutter

1. Télécharger Flutter depuis : [https://docs.flutter.dev/install](https://docs.flutter.dev/install)
2. Décompresser l'archive téléchargée
3. Ajouter le dossier `bin` de Flutter dans les **variables d'environnement** (PATH)
4. On peut l'utiliser avec **VS Code** ou **Android Studio**

Une fois installé, dans l'IDE on trouve **"New Flutter Project"** pour créer un projet.

---

## 🗂️ Structure d'un projet Flutter

On va dans `lib/` → `main.dart`. C'est là que se trouve le point d'entrée de l'app avec le `MaterialApp`, qui peut avoir un `home` contenant une page ou un `Scaffold`.

![5s9.jpeg](images/5s9.jpeg)
![4s9.jpeg](images/4s9.jpeg)
![3s9.jpeg](images/3s9.jpeg)
![2s9.jpeg](images/2s9.jpeg)
![1s9.jpeg](images/1s9.jpeg)

---

## 🎨 Thème global de l'app

Pour appliquer un thème à toute l'application (couleurs de la navbar, icônes en style arrondi, etc.), on configure `ThemeData` dans `MaterialApp` :

```dart
Widget build(BuildContext context) {
  return MaterialApp(
    theme: ThemeData(
      primarySwatch: Colors.pink,
      useMaterial3: false, // utilise Material Design 2 (icônes arrondies)
    ),
    title: "App counter du session 9",
    home: HomePage(),
  );
}
```

> 💡 `useMaterial3: false` fait passer en Material Design 2 — les icônes et la navbar prennent le style arrondi de Material 2.

![res_exec.png](images/res_exec.png)

---

## 📝 Partie supplémentaire — Analyse du code de la session 9

### `main.dart` — point d'entrée

```dart
void main() => runApp(MyApp());
```

`MyApp` est un `StatelessWidget` car elle ne fait que configurer le `MaterialApp` — aucun état dynamique nécessaire à ce niveau.

---

### `MyApp` — configuration globale

```dart
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primarySwatch: Colors.pink,
        useMaterial3: false,
      ),
      title: "App counter du session 9",
      home: HomePage(),
    );
  }
}
```

`MaterialApp` ici utilise `home:` directement (sans `routes:`). C'est correct pour une app simple avec une seule page.

---

### `HomePage` — page avec état (StatefulWidget)

```dart
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}
```

`HomePage` est un `StatefulWidget` parce que le compteur (`counter`) est une variable interne qui change dynamiquement — il faut donc un état pour mettre à jour l'affichage.

---

### `_HomePageState` — logique et affichage

```dart
class _HomePageState extends State<HomePage> {
  int counter = 0; // variable d'état interne — privée (_)
```

`counter` est la variable d'état. Le `_` devant `_HomePageState` signifie que cette classe est **privée** au fichier.

**AppBar** :

```dart
appBar: AppBar(
  title: Text(
    "Counter App",
    style: TextStyle(
      fontSize: 40,
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontStyle: FontStyle.italic,
    ),
  ),
  backgroundColor: Colors.blue,
),
```

Le titre est stylisé manuellement (gras, italique, blanc, taille 40). `backgroundColor` passe en bleu, ce qui écrase la couleur du thème rose pour cette `AppBar` uniquement.

**Body** :

```dart
body: Center(
  child: Text(
    "La valeur du counter => $counter",
    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.indigo),
  ),
),
```

`$counter` est une **interpolation de variable** dans une chaîne Dart — Flutter affiche automatiquement la valeur à jour à chaque `setState()`.

**FloatingActionButtons** :

```dart
floatingActionButton: Row(
  mainAxisAlignment: MainAxisAlignment.end,
  children: [
    FloatingActionButton(
      child: Icon(Icons.remove),
      onPressed: () {
        setState(() {
          --counter;
          print(counter);
        });
      },
    ),
    SizedBox(width: 320), // espace fixe entre les deux boutons
    FloatingActionButton(
      child: Icon(Icons.add),
      onPressed: () => setState(() {
        ++counter;
        print(counter);
      }),
    ),
  ],
),
```

Deux syntaxes différentes pour `onPressed` — les deux sont correctes :

| Syntaxe | Exemple |
|---------|---------|
| Bloc `{}` | `onPressed: () { setState(() { --counter; }); }` |
| Arrow `=>` | `onPressed: () => setState(() { ++counter; })` |

> ⚠️ Le `SizedBox(width: 320)` est une **largeur fixe** pour espacer les deux boutons. C'est fragile car ça dépend de la taille de l'écran. Une meilleure approche est d'utiliser `Spacer()` à la place :

```dart
// Plus robuste — s'adapte à toutes les tailles d'écran
Row(
  mainAxisAlignment: MainAxisAlignment.end,
  children: [
    FloatingActionButton(child: Icon(Icons.remove), onPressed: () => setState(() => --counter)),
    Spacer(), // prend tout l'espace disponible entre les deux boutons
    FloatingActionButton(child: Icon(Icons.add), onPressed: () => setState(() => ++counter)),
  ],
)
```

> 💡 `print(counter)` dans `setState()` est utile pour déboguer — tu vois la valeur dans la console à chaque appui.