# Purdue-Dining

A bash script that retrieves information from the Purdue dining hall api which it then uses that information that it got from curl and jq to figure out which dining halls are open.

## The Problem

Not knowing when the dining halls are open and for what meal (breakfast, lunch, or dinner) which costs you time having to constantly go to the Purdue website and search it up. I’m solving this with my script because it's an actual problem that I run into and I thought that I could actually use this script after I complete this project.

## How It Works

Uses curl in order to get data from the Purdue dining hall API. Which it then uses in order to determine what dining halls are open, closed, and to be opened. Then it outputs which are opened now and will be opened later in the day.

## Tech Stack

- **Language:** Bash
- **External tools:** curl, Purdue HFS dining API, jq, date

## Setup

Requires `curl` and `jq`. On macOS, install jq with `brew install jq`.

```bash
git clone https://github.com/sebrcast/Purdue-Dining
cd Purdue-Dining
chmod +x dininghall.sh
```

## Usage

```bash
./dininghall.sh
```
Example:
Purdue Dining - Saturday, November 28, 2026, 14:25

===== Checking Earhart =====
Dinner: UPCOMING - opens at 17:00

===== Checking Ford =====
Dinner: UPCOMING - opens at 17:00

===== Checking Hillenbrand =====
Late Lunch: OPEN until 17:00
 SafeBytes - Top 9 Free:
   - Chicken Thighs with Princess Rub
   - Roasted Garlic Herb Fingerling Potatoes
   - Roasted Brussels Sprouts
   - Allergy Free Mixed Fruit Crisp
 Clickbait:
   - Rotini
   - Marinara Sauce
   - GF Alfredo Sauce
   - Crushed Red Pepper
   - Grated Parmesan Cheese
   - Garlic and Herb Breadstick
   - Cheese Sauce
 Power Up:
   - Greek Mozzarella Fish
   - Vegan Pub Fried Fish
   - Roasted Brussels Sprouts
 Cookie Cache:
   - Cran & Blueberry White Choc Chip Cookie
   - Strawberry Rhubarb Pie
   - Fudge Ribbon Cake
 Bit by Bit:
   - Sandwich Toppers
   - Hamburger Bun
   - Spicy Breaded Chicken Breast
   - Bread and Butter Pickle
   - Hot Honey Sauce
   - Sriracha Coleslaw
   - Crinkle Cut Fries
 Data Crunch:
   - Salad Bar
   - Yogurt Bar
   - Mango Cubes
   - Peach Slices
 Firewall:
   - Pita Bread
   - Halal Chicken Shawarma
   - Shredded Lettuce
   - Diced Tomatoes
   - Diced Onion
   - Crumbled Feta Cheese
   - Garlic Hummus
   - Tzatziki Sauce
   - Kettle Potato Chips
 By Request:
   - Veggie Burger
   - Vegetarian Chicken Nugget
   - Vegan Shredded Mozzarella Cheese
   - Homefree Chocolate Chip Cookie
   - Italian Ice
   - Homefree Chocolate Chip Brownie
Dinner: UPCOMING - opens at 17:00

===== Checking Wiley =====
Dinner: UPCOMING - opens at 17:00

===== Checking Windsor =====
Late Lunch: OPEN until 17:00
 Halal:
   - Halal Buffalo Lime Chicken Thighs
   - Roasted Sweet Whipped Potatoes
   - Cheddar Jalapeno Cornbread
   - Roasted Broccoli
 Regent Grill:
   - Breaded Pork Tenderloin
   - Caramelized Onions
   - Swiss Cheese
   - Black Jack Burger Sauce
   - Hamburger Bun
   - Sandwich Toppers
   - Cheddar Jalapeno Potato Nugget
   - Creamy Coleslaw
 Pasta Bar:
   - Cheese Lasagna Rollup
   - GF Alfredo Sauce
   - Roasted Asparagus Cuts & Tips
   - Pasta Bar
 Chelsea Garden:
   - Watermelon Slices
   - Blueberries
   - Salad Bar
 Grain Central Station:
   - Elote Quinoa Salad
   - Rotini Pasta Salad
 Abby Road Deli:
   - Garlic Hummus
   - Deli Bar
 Devonshire Way:
   - Browned Butter Blueberry Cobbler
   - Coconut Cream Pie
   - Snickerdoodle Cookie
 By Request:
   - Italian Ice
   - Homefree Chocolate Chip Cookie
   - Homefree Chocolate Chip Brownie
   - GF White Bread
   - GF Hamburger Bun
   - Vegetarian Burger
   - Vegan Shredded Mozzarella Cheese
   - Vanilla Soy Milk
   - Chocolate Soy Milk
Dinner: UPCOMING - opens at 17:00
## Roadmap

- [x] Meal output
- [ ] Dietary Restriction support
- [ ] Macro counting

## Author

Sebastian Casteel ([@sebrcast](https://github.com/sebrcast))
