# Récupération des données depuis S3
system("aws s3 cp s3://ilo/diffusion/projet/input/loto_201911.zip ./loto_201911.zip")

# Décompression du fichier
unzip("loto_201911.zip", exdir = "input/loto")

# Chargement des données dans un dataframe
loto_raw <- read.csv2("input/loto/loto_201911.csv")

# Vérification des données
View(loto_raw)
dim(loto_raw)