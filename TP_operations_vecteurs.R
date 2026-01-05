# TP Opérations sur les Vecteurs en R

# 1. Créer les vecteurs v et w
v <- c(-1, 2, 4, 2, 0)
w <- c(0, 3, -1, 0, 2)

print("Vecteur v :")
print(v)
print("Vecteur w :")
print(w)

# Opérations mathématiques
print("Somme v + w :")
print(v + w)

print("Différence v - w :")
print(v - w)

print("Produit v * w :")
print(v * w)

print("Rapport v / w :")
print(v / w)

print("v + 3 :")
print(v + 3)

print("Somme des éléments de v :")
print(sum(v))

print("Produit des éléments de v :")
print(prod(v))

# 2. Comparaison élément par élément
print("v > w :")
print(v > w)

# 3. Logarithme et division par zéro
print("log(v) - Attention aux warnings :")
print(log(v))  # Warning pour valeurs <= 0

print("0/0 :")
print(0/0)  # NaN avec warning

# 4. Combiner v et w en z
z <- c(v, w)
print("Vecteur z (combinaison de v et w) :")
print(z)
# Équivalent Python : z = v + w (pour des listes)

# 5. Opérations avec recyclage (comportement bizarre)
print("z + v (recyclage) :")
print(z + v)  # z a 10 éléments, v a 5 -> recyclage de v

print("z - v :")
print(z - v)

print("z * v :")
print(z * v)

print("z / v :")
print(z / v)

# 6. Corriger avec if statement
# Vérifier les longueurs avant opérations
if (length(z) == length(v)) {
  print("z + v (sans recyclage) :")
  print(z + v)
} else {
  print("Erreur : longueurs différentes, opération impossible sans recyclage")
}

# Pour éviter le recyclage, on peut utiliser des conditions
# Mais en R, le recyclage est automatique, donc pour "corriger",
# on peut vérifier et avertir ou tronquer
if (length(z) != length(v)) {
  warning("Longueurs différentes : recyclage appliqué")
}