# Project Workflow

## Purpose

The goal of this project is to develop a reproducible research framework for investigating intraday momentum trading using statistical modeling, machine learning, and signal processing techniques.

The emphasis is on understanding *why* certain momentum setups succeed or fail rather than simply producing trading signals. The resulting models will ultimately serve as a decision-support system for discretionary trading.

---

# Project Philosophy

This project follows a scientific workflow.

Every result should be:

- Reproducible
- Documented
- Explainable
- Tested on unseen data
- Free from look-ahead bias

The objective is to build a research platform capable of evaluating many trading hypotheses rather than developing a single fixed strategy.

---

# High-Level Workflow

```text
Market Data
     │
     ▼
Download & Validation
     │
     ▼
Database Storage
(DuckDB + Parquet)
     │
     ▼
Feature Engineering
     │
     ▼
Label Generation
     │
     ▼
Machine Learning
     │
     ▼
Backtesting
     │
     ▼
Performance Evaluation
     │
     ▼
Decision Support Dashboard
```

---

# Phase 1 — Data Collection

## Objectives

- Download historical market data.
- Validate downloaded data.
- Store raw data without modification.
- Maintain metadata describing available datasets.

## Deliverables

- Data download pipeline
- Validation functions
- Download logs

---

# Phase 2 — Data Storage

## Objectives

Create a scalable data storage system capable of handling large historical datasets efficiently.

### Technologies

- DuckDB
- Apache Parquet
- Arrow

### Design Principles

- Never modify raw data.
- Store processed data separately.
- Support rapid filtering by symbol and date.
- Optimize for analytical queries.

---

# Phase 3 — Feature Engineering

Transform raw market data into predictors suitable for machine learning.

Potential feature categories include:

## Price

- Returns
- Log returns
- Gap percentage
- Distance from previous close
- Distance from opening price

## Trend

- EMA
- SMA
- VWAP
- MACD

## Momentum

- Price velocity
- Price acceleration
- Rolling slope
- Curvature

## Volume

- Relative volume
- Dollar volume
- Volume acceleration
- Cumulative volume

## Volatility

- ATR
- Rolling standard deviation
- Bollinger Band width

## Signal Processing

- Wavelet coefficients
- Savitzky-Golay derivatives
- Rolling polynomial models

## Market Regime

- Market trend
- Sector strength
- Volatility regime
- Market breadth

---

# Phase 4 — Label Generation

Define objective outcomes for supervised learning.

Examples include:

- Successful breakout
- Failed breakout
- Continuation
- Reversal
- Future return
- Maximum favorable excursion
- Maximum adverse excursion

Labels should always be generated using only future information that would not have been available at prediction time.

---

# Phase 5 — Machine Learning

Initial focus:

- XGBoost
- Gradient Boosting Machines

Potential future models:

- Random Forest
- LightGBM
- CatBoost
- Neural Networks

The objective is not only accurate prediction but also model interpretability.

---

# Phase 6 — Model Validation

Validation should mimic live trading as closely as possible.

Preferred methods:

- Walk-forward validation
- Rolling training windows
- Out-of-sample testing

Avoid:

- Random train/test splits
- Data leakage
- Overfitting to historical data

Evaluation should include both statistical and trading metrics.

---

# Phase 7 — Backtesting

Simulate realistic trading.

Components:

- Entry rules
- Exit rules
- Position sizing
- Commissions
- Slippage
- Risk management

Primary outputs:

- Trade log
- Equity curve
- Drawdown statistics
- Performance metrics

---

# Phase 8 — Decision Support Dashboard

Develop a Shiny application that provides:

## Current Market

- Candidate stocks
- Model probabilities
- Technical summaries

## Historical Analysis

- Similar historical setups
- Trade outcomes
- Feature importance

## Research

- Model performance
- Strategy comparisons
- Regime analysis

---

# Software Development Workflow

Development should proceed in small, reproducible milestones.

Suggested order:

1. Repository setup
2. `renv` environment
3. DuckDB database
4. Data download pipeline
5. Feature engineering
6. Label generation
7. Baseline model
8. Backtesting framework
9. Dashboard
10. Live decision support

---

# Development Principles

- Build modular functions.
- Keep data collection separate from analysis.
- Store raw data only once.
- Make every processing step reproducible.
- Document assumptions.
- Use version control for all changes.
- Test each module independently before integration.

---

# Long-Term Vision

The long-term goal is to build a general research platform for studying intraday market behavior.

The platform should support multiple trading strategies, including:

- Gap-and-go momentum
- Opening range breakouts
- VWAP continuation
- Mean reversion
- Market regime classification
- Signal processing approaches
- Explainable machine learning

Rather than creating a fully automated trading system, the ultimate objective is to develop a statistically rigorous, explainable decision-support platform that helps identify high-probability trading opportunities while providing insight into *why* those opportunities exist.