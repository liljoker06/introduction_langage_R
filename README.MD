# TP R — Vecteurs

Ce document constitue le **corrigé de TP** consacré aux **vecteurs en R**. Il présente les solutions attendues, accompagnées d’explications techniques et de comparaisons avec Python lorsque cela est demandé explicitement.

---

## 1. Rappels sur les vecteurs en R

```r
vect_sans_c <- 0:10
vect_num   <- c(5, 55, 555)
vect_chr   <- c("a", "b", "c", "d", "e")
vect_logic <- c(TRUE, FALSE, TRUE)
vect_NA    <- c(NA, NA, NA)

vect <- c("a", 1, "z")
vect
# [1] "a" "1" "z"
```

### Remarque

Un vecteur en R est **homogène**. Lorsque plusieurs types sont combinés, R applique une **coercition** vers le type le plus général (ici, caractère).

---

## Exercice 1 — Manipulation de vecteurs

### 1. Équivalent de `c()` en Python

#### Listes Python

```python
lst = [1, 2, 3]
lst.append(4)
lst = lst + [5]
```

#### Tableaux NumPy

```python
import numpy as np
arr = np.array([1, 2, 3])
arr = np.append(arr, 4)
```

Dans les deux cas, l’opération crée un nouvel objet, comme en R.

---

### 2. Création d’un vecteur `v` de 1 à 100

En R :

```r
v <- 1:100
```

En Python :

```python
v_list = list(range(1, 101))
v_tuple = tuple(range(1, 101))
```

---

### 3. Accès aux éléments du vecteur `v`

```r
v[1]                     # première valeur
v[length(v)]             # dernière valeur

v[1:5]                   # cinq premières valeurs
v[(length(v)-4):length(v)]  # cinq dernières valeurs

v[-(1:5)]                # toutes sauf les cinq premières
v[-((length(v)-4):length(v))]  # toutes sauf les cinq dernières

v[-c(1:5, (length(v)-4):length(v))]
# toutes sauf les cinq premières et les cinq dernières
```

---

### 4. Sélections spécifiques

```r
v[c(1, 4, (length(v)-2):length(v))]
# première, quatrième et trois dernières valeurs

v[-c(1, 4, (length(v)-2):length(v))]
# toutes sauf celles-ci

v[c(1, (length(v)-2):length(v))]
# première et trois dernières valeurs sans la quatrième
```

---

### 5. Décomposition en valeurs paires et impaires

```r
v_pair   <- v[v %% 2 == 0]
v_impair <- v[v %% 2 == 1]
```

Cette opération repose sur l’indexation logique, centrale en R.

---

### 6. Répétition d’un élément

```r
R <- rep("R", 20)
```

---

### 7. Création d’un vecteur mixte

```r
vect <- c(
  rep("R", 5),
  seq(0, 1, by = 0.125)
)
```

Le vecteur final est de type caractère en raison de la coercition.

---

### 8. Répétition d’une séquence

```r
couleurs <- rep(c("Rouge", "Bleu", "Vert"), times = 3)
```

---

## Exercice 2 — Opérations vectorielles

### 1. Création des vecteurs et opérations arithmétiques

```r
v <- c(-1, 2, 4, 2, 0)
w <- c(0, 3, -1, 0, 2)

v + w
v - w
v * w
v / w

v + 3
sum(v)
prod(v)
```

Les opérations sont effectuées élément par élément (vectorisation).

---

### 2. Comparaison entre deux vecteurs

```r
v > w
```

Le résultat est un vecteur logique indiquant, pour chaque position, si la condition est vérifiée.

---

### 3. Warnings et valeurs particulières

```r
log(v)
0/0
```

* `log(v)` génère des avertissements pour les valeurs négatives ou nulles
* `0/0` produit la valeur spéciale `NaN`

---

### 4. Combinaison des vecteurs `v` et `w`

```r
z <- c(v, w)
```

Équivalent en Python :

```python
z = v + w
```

---

### 5. Effet de recyclage

```r
z + v
z - v
z * v
z / v
```

R applique automatiquement le **recyclage** lorsque les longueurs sont compatibles, ce qui peut produire des résultats inattendus.

---

### 6. Contrôle du recyclage avec une condition

```r
if (length(z) %% length(v) == 0) {
  z + v
} else {
  stop("Tailles incompatibles")
}
```

Cette vérification permet d’éviter des erreurs silencieuses lors des calculs vectoriels.

---

## Conclusion

Ce TP met en évidence les principes fondamentaux des vecteurs en R : homogénéité des types, vectorisation des opérations, indexation logique et mécanisme de recyclage. Ces notions sont essentielles pour une utilisation correcte et rigoureuse du langage R.
