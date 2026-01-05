# TP Vecteurs en R

# 1. Équivalent de c() en Python :
# En Python, pour les listes : list.append() ou list.extend()
# Pour les arrays numpy : np.concatenate() ou np.append()
# Exemple Python : ma_liste = [1,2,3]; ma_liste.append(4)  # -> [1,2,3,4]

# 2. Créer un vecteur v avec une séquence de 1 à 100
v <- 1:100
# En Python : list(range(1, 101)) pour une liste, ou tuple(range(1, 101)) pour un tuple

# 3. Afficher diverses parties de v
print("Première valeur :")
print(v[1])  # R est 1-indexé

print("Dernière valeur :")
print(v[length(v)])

print("Cinq premières valeurs :")
print(v[1:5])

print("Cinq dernières valeurs :")
print(v[(length(v)-4):length(v)])

print("Tout sauf les 5 dernières :")
print(v[1:(length(v)-5)])

print("Tout sauf les 5 premières et les 5 dernières :")
print(v[6:(length(v)-5)])

# 4. Extractions spécifiques
print("1ère, 4ème et 3 dernières valeurs :")
indices <- c(1, 4, (length(v)-2):length(v))
print(v[indices])

print("Tout sauf la 1ère, la 4ème et les 3 dernières :")
indices_a_exclure <- c(1, 4, (length(v)-2):length(v))
print(v[-indices_a_exclure])

print("1ère et 3 dernières valeurs, sans la 4ème :")
indices2 <- c(1, (length(v)-2):length(v))
print(v[indices2])

# 5. Décomposer en pairs et impairs
v_pair <- v[v %% 2 == 0]  # Valeurs paires
v_impair <- v[v %% 2 != 0]  # Valeurs impaires

print("Vecteur des valeurs paires :")
print(v_pair)

print("Vecteur des valeurs impairs :")
print(v_impair)

# 6. Créer le vecteur R répété 20 fois
vect_R <- rep("R", 20)
print("Vecteur R répété 20 fois :")
print(vect_R)

# 7. Créer le vecteur spécifique
vect7 <- c(rep("R", 5), seq(0, 1, by = 0.125))
print("Vecteur 7 :")
print(vect7)

# 8. Créer le vecteur avec répétition des couleurs
vect_couleurs <- rep(c("Rouge", "Bleu", "Vert"), 3)
print("Vecteur couleurs :")
print(vect_couleurs)