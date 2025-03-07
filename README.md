# Instacart UI – Flutter

Maquette d'application d'épicerie en ligne, inspirée d'Instacart, réalisée en Flutter.
Projet d'interface uniquement : les données sont codées en dur, sans backend ni gestion d'état.

## Aperçu

| Accueil | Catégories | Détail produit |
|---|---|---|
| <img src="screenshots/home.png" width="250"> | <img src="screenshots/categories.png" width="250"> | <img src="screenshots/detail.png" width="250"> |

## Écrans

| Fichier | Écran | Contenu |
|---|---|---|
| `lib/firstTemplate.dart` | Accueil | Catégories, sections « Fresh Produce » et « Snacks » en carrousels horizontaux, barre de navigation inférieure |
| `lib/secondTemplate.dart` | Catégories | Onglets de catégories et grille « Popular Items » |
| `lib/thirdTemplate.dart` | Détail produit | Image, prix, sélecteur de quantité, description, produits similaires, bouton d'ajout au panier |

Navigation : Accueil → Catégories (clic sur une catégorie) ; Accueil / Catégories → Détail produit (clic sur un produit, l'image, le nom et le prix sont transmis à l'écran).

## Lancer le projet

Prérequis : Flutter avec Dart SDK ≥ 3.5.4.

```bash
flutter pub get
flutter run
```

## Structure

```
lib/
  main.dart             # Point d'entrée, routes
  firstTemplate.dart    # Accueil
  secondTemplate.dart   # Catégories
  thirdTemplate.dart    # Détail produit
assets/images/          # Images des produits
screenshots/            # Captures utilisées dans ce README
```
