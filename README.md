# Recipes

A recipe website built with [Hugo](https://gohugo.io/) and published on GitHub Pages.
Each recipe is one Markdown file. The theme is built into this project (`layouts/`, `static/`),
so the site has no outside theme to keep up to date.

## Writing a recipe

Each recipe is a single Markdown file in `content/recipes/`. Photos are kept separately in
`assets/images/`, and the recipe names its photo in the `image` field:

```
content/recipes/gazpacho.md     the recipe
assets/images/gazpacho.jpg      its photo (optional)
```

Create a new recipe from the template:

```bash
hugo new content recipes/gazpacho.md
```

The header at the top of the file holds the recipe details:

| Field         | Meaning                                                |
|---------------|--------------------------------------------------------|
| `title`       | Name of the recipe                                     |
| `author`      | Who added the recipe                                   |
| `categories`  | Main category and subcategory, e.g. `["Appetizer", "Vegetarian Appetizer"]` |
| `serves`      | Number of people                                       |
| `time`        | Preparation time, e.g. `"45 min"`                      |
| `origin`      | Shown as "From": where or from whom you learned the recipe |
| `image`       | File name of the photo in `assets/images/`             |
| `image_credit` | Only for photos by others: `author`, `source`, `license`, `license_url`, shown under the photo |
| `ingredients` | List of ingredients                                    |
| `draft`       | `true` hides the recipe from the published site        |

Below the header, write the preparation steps and any tips in normal Markdown.
Photos can be any size: the site makes smaller copies by itself. If a recipe names a photo
that is not in `assets/images/`, the build stops and says which file is missing.

## Categories

Categories come from the `categories` field of each recipe. The home page shows a button for
each one, grouped by main category in the order given in `data/categories.yaml`; a category that
is not listed there still gets a button, at the end. Give a recipe both its main category and its
subcategory, so it appears under both. A category can be preselected with a link such as
`/?category=dessert`, which the Categories page uses.

## Recipe websites

The table on the "Recipe websites" page comes from `data/websites.yaml`. To add a website,
add an entry with `name`, `link`, `language` and, optionally, `description`.

## Everyday commands

Type `make help` to see them all.

| Command | What it does |
|---|---|
| `make recipe NAME=gazpacho` | Creates `content/recipes/gazpacho.md` from the template |
| `make preview` | Preview at <http://localhost:1313/>, reloading on every save |
| `make preview-drafts` | Same, but also shows recipes marked `draft: true` |
| `make publish MSG="Add gazpacho"` | Checks that the site builds, then commits and pushes everything |
| `make update` | Gets the latest changes from GitHub |

`make publish` publishes nothing if the site does not build, and says what is wrong.

## Publishing on GitHub Pages (first time)

1. Create an empty **public** repository on GitHub (no README or licence).
2. Connect this folder to it:
   `make setup REPO=git@github.com:USER/REPO.git`
3. In the repository, open **Settings → Pages** and set **Source** to **GitHub Actions**.
4. Run `make publish MSG="First version of the recipe site"`.

From then on, `make publish` is all that is needed. GitHub builds and publishes the site about
a minute after each push (see `.github/workflows/hugo.yml`). A repository named `REPO` is
published at `https://USER.github.io/REPO/`; one named `USER.github.io` at `https://USER.github.io/`.
`baseURL` in `hugo.toml` only matters for local builds; on GitHub it is set automatically.
