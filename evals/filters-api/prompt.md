---
description: Driving the Filters plugin from an external panel. The answer must use the plugin's condition API and apply it.
tags: [handsontable]
runs: 3
max_turns: 15
allowed_tools: [Skill, Read, Glob, Grep]
---

I have a Handsontable 19 grid in plain JavaScript with the columns name, category and price. I built my own filter panel outside the grid: a text box for the name and min/max inputs for the price. How do I apply those values to the grid from my own code, and how do I reset them?
