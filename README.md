# Formation dbt

## Installer les prérequis

Avant de démarrer la formation, installe quatre outils sur ton poste Windows : WSL, Docker, git et just. Un redémarrage
est nécessaire.

### 1. WSL

**WSL** (Windows Subsystem for Linux) fait tourner un vrai Linux (Ubuntu) dans Windows. Dans un PowerShell lancé
**en administrateur** :

```powershell
wsl --install
```

Redémarre, puis ouvre **Ubuntu** depuis le menu Démarrer : il te demande de créer un utilisateur Linux et son mot de
passe. Mets ensuite le système à jour :

```bash
sudo apt update && sudo apt upgrade -y
```

Toutes les commandes qui suivent se lancent dans ce terminal Ubuntu.

### 2. Docker

La plateforme de cours et sa base PostgreSQL tournent dans des **conteneurs Docker**. Deux possibilités, selon la
politique de ton entreprise :

- **Docker Desktop** pour Windows, avec le moteur WSL 2 : dans *Settings › Resources › WSL integration*, active
  l'intégration avec Ubuntu ;
- **Docker Engine** installé directement dans Ubuntu (gratuit, sans interface graphique) :

  ```bash
  curl -fsSL https://get.docker.com | sh
  sudo usermod -aG docker $USER   # utiliser docker sans sudo
  ```

  Ferme puis rouvre le terminal Ubuntu pour que le second réglage prenne effet.

Vérifie :

```bash
docker --version
docker compose version
docker run --rm hello-world
```

### 3. git

git récupère le dossier de la formation et ses mises à jour. Il est en général déjà présent dans Ubuntu :

```bash
git --version                   # sinon : sudo apt install -y git
```

### 4. just

**just** lance des recettes, de petites commandes rangées dans un fichier `justfile` : démarrer la formation, la
mettre à jour...

```bash
sudo apt install -y just
just --version
```

Si `apt` ne trouve pas `just` (versions d'Ubuntu plus anciennes), utilise le script officiel :

```bash
mkdir -p ~/.local/bin
curl --proto '=https' --tlsv1.2 -sSf https://just.systems/install.sh | bash -s -- --to ~/.local/bin
```

Ouvre ensuite un nouveau terminal Ubuntu pour que `just` soit trouvé.

## Démarrer la formation

Depuis le terminal Ubuntu :

```bash
git clone https://github.com/NticoGroup/ntico-formation-dbt.git ~/formation-dbt
cd ~/formation-dbt
cp .env.example .env
just demarrer
```

Travaille toujours dans ton dossier Linux (`~`), et non dans `/mnt/c/...` : c'est beaucoup plus rapide.

Puis ouvre http://localhost:8080 : tout le reste se passe dans le cours, à commencer par l'installation de VS Code
et de l'environnement dbt (leçon 0.2).

## Les recettes

| Recette | Effet |
|---|---|
| `just demarrer` | Démarre la base et la plateforme |
| `just arreter` | Arrête tout (ta progression est conservée) |
| `just maj` | Met à jour le cours (dépôt et image) |
| `just etat` | Montre ce qui tourne |
| `just journaux` | Suit les journaux de la plateforme |
| `just installer` | Installe uv et l'environnement Python du projet dbt |
| `just verifier-poste` | Vérifie que tout est prêt (Docker, base, plateforme, uv, dbt) |

Ton projet dbt est dans `projet-dbt/`.
