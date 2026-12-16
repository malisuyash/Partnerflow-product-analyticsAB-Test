# PartnerFlow — Product Analytics & Experimentation

An end-to-end product analytics project focused on understanding restaurant partner onboarding, identifying funnel drop-offs, and evaluating onboarding improvements through A/B testing.

## Project Overview

Restaurant onboarding involves multiple steps before a partner becomes active. Understanding where partners drop off is essential for improving activation and the overall onboarding experience.

PartnerFlow simulates this journey using synthetic data and applies product analytics techniques to investigate partner behaviour and measure the impact of potential product improvements.

## Business Problem

How can we identify friction in the restaurant partner onboarding journey and determine whether changes to the onboarding experience improve partner activation?

## Project Objectives

- Analyse the restaurant partner onboarding funnel.
- Identify drop-off points across onboarding stages.
- Measure partner activation and conversion rates.
- Compare onboarding experiment groups.
- Evaluate whether an intervention produces a measurable improvement.

## Tech Stack

- **Python:** Data generation and preparation
- **Pandas & NumPy:** Data manipulation and synthetic data generation
- **PostgreSQL:** Data storage and SQL-based analysis
- **SQL:** Funnel analysis, data cleaning, and metric calculation
- **A/B Testing:** Experiment evaluation and statistical analysis

## Dataset

The project uses synthetic data representing 20,000 restaurant partners.

The database includes tables for:

- `partners`
- `experiment_assignments`
- `partner_events`
- `documents`
- `support_tickets`
- `orders`
- `simulation_truth`

The event data intentionally includes duplicate records and anonymous user activity to create realistic data-cleaning challenges.

## Project Workflow

1. Synthetic data generation
2. Data loading into PostgreSQL
3. Data quality checks and cleaning
4. Partner identity stitching
5. Onboarding funnel analysis
6. Experiment and activation analysis
7. Business recommendations

## Project Status

**In Progress** — Currently working on SQL-based data quality checks and preparation for onboarding funnel analysis.

## Disclaimer

This is an independent portfolio project using synthetic data. It is not affiliated with or based on confidential data from any real company.