# TP Dataframe et Régression Logistique en R

# 1. Installer et importer questionr, charger les données
# install.packages("questionr")
library(questionr)
library(jsonlite)  # Pour lire JSON

# Charger les données depuis l'URL
url <- "https://prod-files-secure.s3.us-west-2.amazonaws.com/4e8c04dc-fc73-4d71-98ac92a84f10/questionr.json"
df <- fromJSON(url)

# Describe du dataframe
print("Description du dataframe :")
describe(df)

# 2. Découper age avec icut
df$age_cut <- icut(df$age, c(16, 25, 45, 65, 99))

# irec pour renommer/regrouper qualif
# Supposons que qualif ait des modalités à regrouper
# Exemple : df$qualif_rec <- irec(df, qualif, ... ) - adapter selon les données

# iorder pour nivetud
df$nivetud_ordered <- iorder(df, nivetud)

# 3. Installer dataMaid et générer codebook
# install.packages("dataMaid")
library(dataMaid)

# Générer codebook au format HTML
makeCodebook(df, reportTitle = "Codebook du Dataframe", file = "codebook_df.html")

# Lancer l'app Shiny
# library(shiny)
# runUrl("https://github.com/ekstroem/dataMaid/raw/master/app/app.zip")

# 4. Statistiques sur heures.tv
print("Statistiques sur heures.tv :")
print(paste("Moyenne :", mean(df$heures.tv, na.rm = TRUE)))
print(paste("Écart-type :", sd(df$heures.tv, na.rm = TRUE)))
print(paste("Minimum :", min(df$heures.tv, na.rm = TRUE)))
print(paste("Maximum :", max(df$heures.tv, na.rm = TRUE)))
print("Étendue :")
print(range(df$heures.tv, na.rm = TRUE))
print(paste("Médiane :", median(df$heures.tv, na.rm = TRUE)))
print("Quantiles :")
print(quantile(df$heures.tv, na.rm = TRUE))
print("Summary :")
print(summary(df$heures.tv))

# Boxplot
png("boxplot_heures_tv.png")
boxplot(df$heures.tv, main = "Boxplot heures.tv")
dev.off()

# Histogramme avec breaks
png("hist_heures_tv.png")
hist(df$heures.tv, breaks = c(0, 1, 4, 9, 12), main = "Histogramme heures.tv")
dev.off()

# 5. Variables qualitatives
vars_qual <- c("sexe", "occup", "freres.soeurs", "qualif", "trav.satisf")

for (var in vars_qual) {
  print(paste("Tri à plat pour", var, ":"))
  print(table(df[[var]]))

  print(paste("Fréquences avec questionr::freq pour", var, ":"))
  print(freq(df[[var]]))

  # Diagramme en bâtons
  png(paste0("plot_", var, ".png"))
  plot(table(df[[var]]), main = paste("Diagramme", var))
  dev.off()

  # Camembert
  png(paste0("pie_", var, ".png"))
  pie(table(df[[var]]), main = paste("Camembert", var))
  dev.off()
}

# Les diagrammes en bâtons sont plus pertinents que les camemberts pour comparer les fréquences.

# 6. Vérifier NA dans sport
print("Nombre de NA dans sport :")
print(sum(is.na(df$sport)))

print("Nombre d'individus qui ne pratiquent pas de sport :")
print(sum(df$sport == FALSE, na.rm = TRUE))  # Supposant que sport est logique

# 7. Regrouper nivetud en etud
# Supposons les modalités de nivetud
df$etud <- ifelse(df$nivetud %in% c("Technique", "Professionnel"), "Technique/Professionnel",
                  ifelse(df$nivetud == "Primaire", "Primaire",
                         ifelse(df$nivetud %in% c("Supérieur", "Master", "Doctorat"), "Supérieur", "Secondaire")))

# 8. Régression logistique
model <- glm(sport ~ age + sexe + nivetud + relig + heures.tv, data = df, family = binomial)
print("Résumé du modèle logistique :")
print(summary(model))