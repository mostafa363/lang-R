# Script pour déclarer son amour au langage R
# Traduction du code Python en R

# Générer un nombre aléatoire entre 0 et 1
answer <- sample(0:1, 1)

# Poser la question
print("Est-ce que tu aimes R ?")

# Réponse conditionnelle
if (answer == 0) {
  print("R réfléchit...")
  Sys.sleep(1.5)
  print("Tu aimes R :)")
} else {
  print("R réfléchit...")
  Sys.sleep(1.5)
  print("Tu n'aimes pas R :(")
}