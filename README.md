# Purdue-Dining

A bash script that retrieves information from the Purdue dining hall api which it then uses that information that it got from curl and jq to figure out which dining halls are open.

## The Problem

Not knowing when the dining halls are open and for what meal (breakfast, lunch, or dinner) which costs you time having to constantly go to the Purdue website and search it up. I’m solving this with my script because it's an actual problem that I run into and I thought that I could actually use this script after I complete this project.

## How It Works

Uses curl in order to get data from the Purdue dining hall API. Which it then uses in order to determine what dining halls are open, closed, and to be opened. Then it outputs which are opened now and will be opened later in the day.

## Tech Stack

- **Language:** Bash
- **Libraries:** 
- **External tools:** curl, Purdue HFS dining API, jq, date

## Setup
Requires 'curl' and 'jq'. On macOS, install jq wiht 'brew install jq'.
```bash
git clone https://github.com/sebrcast/Purdue-Dining
cd Purdue-Dining
chmod +x dininghall.sh
```

## Usage

```bash
./dininghall.sh
```
