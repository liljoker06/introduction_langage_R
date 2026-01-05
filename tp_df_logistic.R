# TP : Manipulation de data.frame & Régression logistique
# Projet géré avec renv

cat("\n===== Chargement des packages =====\n")

library(questionr)
library(dataMaid)
library(jsonlite)
library(shiny)

cat("\n===== Chargement des données =====\n")

df <- fromJSON("questionr.json")

str(df)
describe(df)

cat("\n===== Découpage de la variable age =====\n")

df$age_classe <- icut(df$age, c(16, 25, 45, 65, 99))
table(df$age_classe, useNA = "ifany")

cat("\n===== Regroupement et ordonnancement =====\n")

df$qualif <- irec(df$qualif)
df$nivetud <- iorder(df$nivetud)

cat("\n===== Génération du codebook =====\n")

makeCodebook(
  df,
  output = "html",
  filename = "codebook_df"
)

runUrl("https://github.com/ekstroem/dataMaid/raw/master/app/app.zip")

cat("\n===== Analyse de la variable heures.tv =====\n")

mean(df$heures.tv, na.rm = TRUE)
sd(df$heures.tv, na.rm = TRUE)
min(df$heures.tv, na.rm = TRUE)
max(df$heures.tv, na.rm = TRUE)
range(df$heures.tv, na.rm = TRUE)
median(df$heures.tv, na.rm = TRUE)
quantile(df$heures.tv, na.rm = TRUE)
summary(df$heures.tv)

cat("\n===== Graphiques =====\n")

pdf("boxplot_heures_tv.pdf")
boxplot(df$heures.tv, main = "Heures de télévision par jour")
dev.off()

pdf("hist_heures_tv.pdf")
hist(
  df$heures.tv,
  breaks = c(0, 1, 4, 9, 12),
  main = "Histogramme des heures de télévision",
  xlab = "Heures de télévision"
)
dev.off()

cat("\n===== Variables qualitatives =====\n")

vars_qual <- c("sexe", "occup", "freres.soeurs", "qualif", "trav.satisf")

lapply(df[vars_qual], table)
lapply(df[vars_qual], questionr::freq)

plot(table(df$sexe))
pie(table(df$sexe))

cat("\n===== Vérification de la variable sport =====\n")

sum(is.na(df$sport))
table(df$sport)
sum(df$sport == "Non", na.rm = TRUE)

cat("\n===== Regroupement de la variable nivetud =====\n")

df$etud <- NA

df$etud[df$nivetud %in% c("CAP", "BEP", "Bac professionnel")] <- "Technique/Professionnel"
df$etud[df$nivetud %in% c("Primaire")] <- "Primaire"
df$etud[df$nivetud %in% c("Licence", "Master", "Doctorat")] <- "Supérieur"
df$etud[df$nivetud %in% c("Collège", "Lycée")] <- "Secondaire"

df$etud <- factor(df$etud)

table(df$etud, useNA = "ifany")

cat("\n===== Régression logistique =====\n")

modele_logit <- glm(
  sport ~ age + sexe + etud + relig + heures.tv,
  data = df,
  family = binomial(link = "logit")
)

summary(modele_logit)
