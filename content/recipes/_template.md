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
title: "Apple Strudel"

# Date the recipe was added (YYYY-MM-DD).
date: 2026-12-12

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
categories: ["Dessert"]

# Number of people. A plain number, without quotes.
serves: 6

# Preparation time, free text in quotes, e.g. "45 min" or "20 min + 1 h baking".
time: "1 h 30 min"

# Shown as "From": where or from whom you learned the recipe.
origin: "Grandmother's recipe book"

# Photo (optional): put the picture in assets/images/ and write its file name
# here, e.g. "apple-strudel.jpg". Any size is fine; the site shrinks it.
# Without a photo, delete this line or leave it empty: image: ""
image: ""
# Only for a photo that is not your own: credit it by adding these lines.
# image_credit:
#   author: "Jane Doe"
#   source: "https://commons.wikimedia.org/wiki/File:Example.jpg"
#   license: "CC BY-SA 4.0"
#   license_url: "https://creativecommons.org/licenses/by-sa/4.0/"

# Ingredients: one per line, each starting with "  - " and in quotes.
# *italic* and **bold** work here too.
ingredients:
  - "250 g flour"
  - "1 kg apples (e.g. Boskoop)"
  - "80 g sugar"
  - "1 teaspoon cinnamon"
  - "50 g raisins (optional)"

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

A short introduction to the dish (optional).

## Preparation

1. Knead the flour with a little water and oil into a smooth dough and let it rest for 30 minutes.
2. Peel and slice the apples, mix with sugar, cinnamon and raisins.
3. Roll out the dough very thinly, spread the filling over it and roll it up.
4. Bake at 180 °C for about 40 minutes.

## Tips, variations and comments

Serve warm with vanilla sauce or a scoop of ice cream.

## Online resource

https://www.example.com/link-to-the-original-recipe
