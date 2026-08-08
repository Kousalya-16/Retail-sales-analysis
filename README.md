# Retail Sales Analysis – Power BI

## Project Overview

This project focuses on analyzing retail sales data using **Power BI** to understand sales performance, profitability, customer segments, product categories, and regional performance.

The project started with a single flat retail sales table. The data was transformed using **Power Query** into a structured **Star Schema** consisting of dimension tables and a fact table. DAX measures were then created to support KPI calculations and interactive dashboard analysis.

---

## 📊 Dashboard Preview

![Retail Sales Analysis Dashboard](Dashboard.png)

## 🎯 Business Objectives

The main objectives of this project are to:

- Analyze overall sales and profit performance
- Track sales trends over time
- Compare sales across product categories
- Analyze sales by customer segment
- Identify regional sales performance
- Compare profitability across product categories
- Create interactive KPIs and slicers for business analysis
- Build a reusable Star Schema data model

---

## 🗂️ Data Model

The original dataset was a single flat table. To demonstrate dimensional modeling, the data was transformed into a **Star Schema**.

### Dimension Tables

#### Dim Customer
Contains unique customer-level information:

- Customer ID
- Customer Name
- Segment

Customer ID was used as the unique key and duplicate customer records were removed.

#### Dim Product
Contains unique product information:

- Product ID
- Product Name
- Category
- Sub Category

Product ID was used as the unique key.

#### Dim Location
Contains unique geographical information:

- Location Key
- Country
- City
- State
- Postal Code
- Region

A Location Key was created to uniquely identify each location record.

#### Dim Date
A dedicated Date dimension was created containing:

- Date
- Day
- Day Name
- Month
- Month Name
- Quarter
- Year
- Year-Month

The date table contains a continuous range of dates between the minimum and maximum order dates to support proper time-based analysis.

### Fact Table

#### Fact Sales
Contains transactional-level information and business measures:

- Order ID
- Order Date
- Ship Date
- Ship Mode
- Customer ID
- Product ID
- Location Key
- Sales
- Quantity
- Discount
- Profit

The fact table stores the transactional data, while the dimension tables provide descriptive attributes for analysis.

---

## 🔗 Relationships

The model follows a **one-to-many relationship** between dimensions and the Fact Sales table.

```text
              Dim Customer
                    │
                    │ 1 : *
                    ▼
Dim Product ───► Fact Sales ◄─── Dim Location
                    ▲
                    │
                    │ 1 : *
                Dim Date
