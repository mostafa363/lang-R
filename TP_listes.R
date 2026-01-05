# TP Listes en R

# Création de la liste comme dans l'exemple
title <- "Ma première liste en R"
id_client <- c("Id1", "Id2", "Id3", "Id4", "Id5")
product <- c("aa", "bb", "cc", "dd", "ee")
price <- c(101, 102, 103, 104, 105)
paiement_status <- c(TRUE, FALSE, TRUE, FALSE, TRUE)
l <- list(title, id_client, product, price, paiement_status)

# Donner des noms aux éléments de la liste pour un accès plus facile
names(l) <- c("title", "id_client", "product", "price", "paiement_status")

print("Liste complète :")
print(l)

# 1. Afficher le statut des paiements (dernier item)
print("Statut des paiements (l[[5]] ou l$paiement_status) :")
print(l[[5]])
print(l$paiement_status)

# 2. Afficher les id_client (accès à un item particulier)
print("ID clients (l[[2]] ou l$id_client) :")
print(l[[2]])
print(l$id_client)

# 3. Afficher les id_client et leur statut des paiement (range non ordonné)
print("ID clients et statut paiements (l[c(2,5)]) :")
print(l[c(2,5)])

# 4. Afficher les produits, leur prix et le statut des paiements (range ordonné)
print("Produits, prix et statut paiements (l[3:5]) :")
print(l[3:5])

# 5. Afficher tous sauf les id_client (privation sur un item)
print("Tous sauf ID clients (l[-2]) :")
print(l[-2])

# 6. Afficher tous sauf le title et les id_client (privation sur plusieurs items)
print("Tous sauf title et ID clients (l[-c(1,2)]) :")
print(l[-c(1,2)])