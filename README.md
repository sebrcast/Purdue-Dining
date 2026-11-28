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
Purdue Dining - Saturday, November 28, 2026, 12:27

===== Checking Earhart =====
Lunch: OPEN
Dinner: UPCOMING - Opens at 17:00:00

===== Checking Ford =====
Lunch: OPEN
Dinner: UPCOMING - Opens at 17:00:00

===== Checking Hillenbrand =====
Lunch: OPEN
Late Lunch: UPCOMING - Opens at 14:00:00
Dinner: UPCOMING - Opens at 17:00:00

===== Checking Wiley =====
Lunch: OPEN
Dinner: UPCOMING - Opens at 17:00:00

===== Checking Windsor =====
Lunch: OPEN
Late Lunch: UPCOMING - Opens at 14:00:00
Dinner: UPCOMING - Opens at 17:00:00
## Roadmap

- [ ] Dietary Restriction support
- [ ] Macro counting

## Author

Sebastian Casteel ([@sebrcast](https://github.com/sebrcast))
