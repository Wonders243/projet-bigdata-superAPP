import kagglehub
import shutil
from pathlib import Path

# Télécharger le dataset
print(" Téléchargement du dataset Nova depuis Kaggle")
dataset_path = kagglehub.dataset_download(
    "adityathakekar/nova-50m-transactions-super-app"
)

dataset_path = Path(dataset_path)
print(f"Dataset téléchargé dans : {dataset_path}")

# Dossier cible du projet
project_dir = Path("../data/raw")
project_dir.mkdir(parents=True, exist_ok=True)

files = [
    "nova_interactions_massive.csv",
    "nova_users_large.csv",
    "nova_services_large.csv"
]

#  Copie vers le projet
for file_name in files:
    src = dataset_path / file_name
    dst = project_dir / file_name

    if dst.exists():
        print(f"{file_name} déjà présent, copie ignorée")
    else:
        print(f"Copie de {file_name} vers data/")
        shutil.copy(src, dst)

print(" Téléchargement et préparation locale terminés.")
