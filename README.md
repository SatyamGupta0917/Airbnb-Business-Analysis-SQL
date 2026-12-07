# Airbnb Business Analysis Using PostgreSQL

## Project Overview

This project focuses on analysing Airbnb's property listings, host performance, booking patterns, pricing strategies, guest engagement and revenue trends using PostgreSQL.

The objective is to leverage data-driven insights to identify business growth opportunities, improve customer satisfaction, optimise pricing strategies and evaluate listing performance.

## Business Objectives

- Analyse property diversity and identify underrepresented property categories.
- Evaluate guest satisfaction and listing performance.
- Identify high-performing and underperforming hosts.
- Analyse booking trends and occupancy patterns.
- Evaluate pricing strategies across property categories.
- Understand customer engagement through guest reviews.
- Analyse revenue trends, seasonal performance and year-over-year growth.

## Dataset Description

The project uses three interconnected datasets:

| Table | Description |
|---|---|
| Listings | Property details, host information, property types and guest ratings |
| Calendar | Daily availability, nightly pricing and booking-related information |
| Reviews | Guest feedback, reviewer information and review submission dates |

[Download Dataset] https://drive.google.com/drive/folders/15aLPuIqtYxKYP4N6t-pG5QR30SBRSIn4


## Tools and Technologies

- PostgreSQL
- pgAdmin 4
- SQL
- GitHub

## SQL Concepts Applied

- Data Cleaning and Transformation
- Data Type Conversion
- Aggregate Functions
- INNER JOIN and LEFT JOIN
- Subqueries
- Common Table Expressions (CTEs)
- CASE WHEN Statements
- Date and Time Functions
- GROUP BY and HAVING
- Window Functions
- ROW_NUMBER()
- DENSE_RANK()
- PERCENT_RANK()
- LAG()

## Key Business Analysis Areas

### 1. Property Diversity Analysis

- Identification of unique listings and property categories.
- Analysis of the top five most common property types.
- Assessment of property distribution across the platform.

### 2. Guest Satisfaction Analysis

- Evaluation of guest review scores.
- Identification of high-performing and underperforming listings.
- Assessment of potential service improvement opportunities.

### 3. Host Performance Analysis

- Identification of hosts managing multiple properties.
- Calculation of review-weighted host ratings.
- Identification of hosts requiring quality improvement interventions.
- Ranking hosts based on customer review volume.

### 4. Booking and Occupancy Analysis

- Analysis of listing availability during January 2024.
- Identification of potentially underutilised properties.
- Evaluation of listing-level occupancy indicators.

### 5. Pricing Strategy Analysis

- Comparison of average nightly prices across property types.
- Identification of premium-priced listings.
- Identification of affordable property categories priced below $150 per night.

### 6. Customer Engagement Analysis

- Identification of the top 10 most active reviewers.
- Analysis of review frequency across listings.
- Identification of properties receiving no reviews in 2023.
- Ranking customer reviews based on submission dates.

### 7. Revenue and Growth Analysis

- Listing-level revenue potential analysis.
- Revenue-based listing rankings.
- Seasonal performance analysis for June, July and August.
- Percentile-based property performance segmentation.
- Year-over-year revenue growth analysis using LAG().

## Business Applications

The analysis supports business decisions related to:

- Pricing optimisation
- Host performance management
- Customer experience improvement
- Property portfolio expansion
- Seasonal marketing campaigns
- Revenue growth opportunities
- Customer engagement strategies

## Analytical Limitations

Calendar availability is used as a proxy for occupancy. Unavailable dates may include host-blocked dates rather than confirmed bookings. Similarly, calendar prices represent potential revenue rather than verified realised revenue.
