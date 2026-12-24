---
# ============================================================================
#  TEMPLATE FOR A NEW RECIPE
#  1. Copy this file in the same folder and name it after the recipe, using
#     lowercase letters and hyphens:  content/recipes/apple-strudel.md
#     (or run:  make recipe NAME=apple-strudel  which creates the same thing)
#  2. Fill in the fields below. Lines starting with # are comments and can
#     stay or be deleted; they never appear on the website.
#  3. Check it with  make preview , then put it online with
#     make publish MSG="Add apple strudel"
#  This file itself is never published (see ignoreFiles in hugo.toml).
# ============================================================================

# Name of the recipe, as shown on the website. Keep the quotes.
title: "Pizza Dough"

# Date the recipe was added (YYYY-MM-DD).
date: 2026-12-24

# Who added the recipe. Shown as "Added by ..." at the bottom of the page.
author: "Michael"

# Categories: give the main category AND, if there is one, the subcategory,
# so the recipe appears under both filter buttons. Available categories:
#
#   Main category    Subcategories
#   -------------    ------------------------------------------------
#   "Appetizer"      "Appetizer with Meat", "Vegetarian Appetizer"
#   "Main Course"    "Main Course with Meat", "Vegetarian Main Course"
#   "Dessert"
#   "Drink"          "Cocktail"
#   "Salad"
#   "Soup"
#   "Other"
#
# Examples:  ["Dessert"]   or   ["Main Course", "Vegetarian Main Course"]
# Spell them exactly as above. A new name creates a new category; add it to
# data/categories.yaml to choose where its button appears.
categories: ["Main Course", "Vegetarian Main Course"]

# Number of people. A plain number, without quotes.
serves: 4

# Preparation time, free text in quotes, e.g. "45 min" or "20 min + 1 h baking".
time: "1 h 30 min"

# Shown as "From": where or from whom you learned the recipe.
origin: "Mutti"

# Photo (optional): put the picture in assets/images/ and write its file name
# here, e.g. "apple-strudel.jpg". Any size is fine; the site shrinks it.
# Without a photo, delete this line or leave it empty: image: ""
image: "pizza-dough.jpg"
image_credit:
  author: "Tim Patterson"
  source: "https://www.flickr.com/photos/72248790@N00/374145586"
  license: "CC BY-SA 2.0"
  license_url: "https://creativecommons.org/licenses/by-sa/2.0/"

# Ingredients: one per line, each starting with "  - " and in quotes.
# *italic* and **bold** work here too.
ingredients:
  - "350 g flour"
  - "200 gr water (lukewarm)"
  - "1/2 cube yeast (20 g)"
  - "25 gr olive oil"
  - "1 tea spoon salt"
  - "1 pinch of suger"

# true = hidden on the website (only visible with  make preview-drafts ).
# Set to false when the recipe is ready.
draft: false
---

<!--
Everything below the line with --- is the recipe text, written in Markdown:
  ## Heading         a section heading
  1. step           a numbered list (the numbers count up by themselves)
  - point           a bullet list
  *italic*  **bold**  [link text](https://example.com)
Sections are optional: delete the ones you don't need. This comment block
itself is not shown on the website.
-->

I typically prepare the dough in the multifunctional cooking machine (Thermomix or Monsieur Cuisine). The provided quantities are enough for one big baking sheet. 

## Preparation

1. Give all the ingredients in the mixing bowl and knead the dough for 2 min into a smooth dough.
2. Put the dough on a baking sheet lined with parchment paper and let it grow on a warm spot (e.g., oven at 35 °C) for 60 min until it doubles volume. 
3. Roll out the dough very thinly, spread the filling over it.
4. Bake at 220 °C for about 10 minutes.

## Tips, variations and comments

I use "Mutti" tomato sauce mixed with olive oil and salt as basis before putting the toppings of your choice.

