# Freight Class Determination

This project implements a blockchain-based freight classification platform using Clarity smart contracts. Built to help freight class consultants streamline product analysis and NMFC assignment with verifiable on-chain records.

## What This Does

The contract handles the core workflow for freight classification:
- Calculates product density from weight and dimensions
- Automatically determines freight class based on NMFC density standards (Class 50 through Class 400)
- Stores classification records with product metadata and NMFC codes
- Provides lookup functions by classification ID or product name

## Technical Implementation

Using Clarity maps for efficient data storage with two-way lookups. The density calculation logic implements industry-standard freight class thresholds, making it straightforward to verify classifications on-chain. Each classification is immutably recorded with submitter identity and timestamp.

The classification algorithm uses nested conditionals to match density values to the appropriate NMFC freight class, ensuring accurate results for shipping documentation.
