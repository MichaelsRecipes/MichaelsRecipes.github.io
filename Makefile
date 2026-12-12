# Address of the published site, worked out from the GitHub repository:
#   git@github.com:USER/REPO.git       -> https://USER.github.io/REPO/
#   git@github.com:USER/USER.github.io -> https://USER.github.io/
SITE_URL = $(shell git remote get-url origin 2>/dev/null | sed -E 's#^(git@github\.com:|https://github\.com/)##; s#\.git$$##' | awk -F/ 'NF==2 { u=tolower($$1); if (tolower($$2)==u".github.io") print "https://"u".github.io/"; else print "https://"u".github.io/"$$2"/" }')

preview: ## Local preview at http://localhost:1313, exactly as visitors will see it
	hugo server --disableFastRender
preview-drafts: ## Local preview that also shows recipes marked draft: true
	hugo server -D --disableFastRender
build: ## Build the site into public/ (only to check; GitHub builds the live site)
	hugo --gc --minify
recipe: ## Create a new recipe: make recipe NAME=gazpacho (photo goes in assets/images/)
	@test -n "$(NAME)" || { echo "Give the recipe a name: make recipe NAME=gazpacho"; exit 1; }
	hugo new content recipes/$(NAME).md
	@echo "Now fill in content/recipes/$(NAME).md and set draft: false when it is ready."
publish: ## Check the build, then commit and push everything: make publish MSG="what changed"
	@git remote get-url origin >/dev/null 2>&1 || { echo "No GitHub repository connected yet. Create an empty one on GitHub, then run:"; echo "  make setup REPO=git@github.com:USER/REPO.git"; exit 1; }
	@hugo --gc --quiet -d $$(mktemp -d) || { echo "Build failed: fix the error above, nothing was published."; exit 1; }
	@if git rev-parse --abbrev-ref --symbolic-full-name @{u} >/dev/null 2>&1; then git pull --rebase --autostash; fi
	git add -A
	@git diff --cached --quiet && echo "Nothing new to publish." || git commit -m "$(or $(MSG),Recipe update)"
	git push -u origin main
	@echo "Pushed. The site updates in about a minute: $(SITE_URL)"
setup: ## Connect this folder to its GitHub repository (once): make setup REPO=git@github.com:USER/REPO.git
	@test -n "$(REPO)" || { echo "Give the repository address: make setup REPO=git@github.com:USER/REPO.git"; exit 1; }
	@if git remote get-url origin >/dev/null 2>&1; then git remote set-url origin $(REPO); else git remote add origin $(REPO); fi
	@echo "Connected to $(REPO)."
	@echo "On GitHub, open the repository's Settings > Pages and set Source to \"GitHub Actions\"."
	@echo "Then run: make publish MSG=\"First version of the recipe site\""
update: ## Get the latest changes from GitHub
	git pull
help: ## Show this help
	@awk 'BEGIN {FS = ":.*##"} /^[a-zA-Z_-]+:.*?##/ { printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2 }' $(MAKEFILE_LIST)
.PHONY: preview preview-drafts build recipe publish setup update help
