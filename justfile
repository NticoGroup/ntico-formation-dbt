# Recettes de la formation. « just » seul affiche la liste.
set dotenv-load
set shell := ["bash", "-euc"]

[private]
default:
    @just --list --unsorted

# Démarrer la base et la plateforme de cours
demarrer:
    docker compose up -d
    @echo "La formation est sur http://localhost:${APP_PORT:-8080}"

# Arrêter (ta progression est conservée)
arreter:
    docker compose down

# Mettre à jour le cours : le dépôt, puis l'image de la plateforme
maj:
    git pull --rebase --autostash
    docker compose pull
    docker compose up -d
    @echo "Cours à jour."

# Voir ce qui tourne
etat:
    docker compose ps

# Suivre les journaux de la plateforme (Ctrl+C pour quitter)
journaux:
    docker compose logs -f app

# Installer uv (si besoin) et l'environnement Python du projet dbt
installer:
    #!/usr/bin/env bash
    set -euo pipefail
    if ! command -v uv >/dev/null && [ ! -x "$HOME/.local/bin/uv" ]; then
      curl -LsSf https://astral.sh/uv/install.sh | sh
    fi
    export PATH="$HOME/.local/bin:$PATH"
    uv --version
    cd projet-dbt && uv sync
    echo "Environnement prêt dans projet-dbt/.venv. Ouvre un nouveau terminal pour que uv soit trouvé partout."

# Vérifier que le poste est prêt : Docker, la base, la plateforme, uv, dbt
verifier-poste:
    #!/usr/bin/env bash
    echec=0
    controle() {
      if (eval "$2") >/dev/null 2>&1; then echo "✔ $1"; else echo "✘ $1"; echo "    → $3"; echec=1; fi
    }
    export PATH="$HOME/.local/bin:$PATH"
    controle "Docker répond" "docker info" \
      "lance Docker Desktop, ou ferme et rouvre le terminal si tu viens d'installer Docker Engine"
    controle "La base de données tourne" "docker compose exec -T postgres pg_isready -U plateforme -d formation" \
      "lance « just demarrer »"
    controle "La plateforme répond sur http://localhost:${APP_PORT:-8080}" "curl -sf http://localhost:${APP_PORT:-8080}/" \
      "lance « just demarrer », puis « just journaux » pour voir ce qui bloque"
    controle "uv est installé" "command -v uv" "lance « just installer »"
    controle "L'environnement Python du projet existe" "test -x projet-dbt/.venv/bin/dbt" "lance « just installer »"
    controle "dbt se connecte à la base" "cd projet-dbt && .venv/bin/dbt debug" \
      "lance « cd projet-dbt && .venv/bin/dbt debug » pour lire l'erreur"
    if [ "$echec" = 0 ]; then echo "Tout est prêt."; else exit 1; fi
