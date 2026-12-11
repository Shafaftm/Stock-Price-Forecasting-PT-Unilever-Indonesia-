# Unilever Indonesia Stock Price Forecasting

Time Series Analysis and Stock Price Forecasting Using ARIMA in R

## 1. Introduction

Stock price data represents a time-dependent dataset that can be analyzed to identify historical patterns, fluctuations, and potential future trends.

This project focuses on analyzing the historical stock prices of **PT Unilever Indonesia Tbk** using time series analysis and the Autoregressive Integrated Moving Average (ARIMA) model.

Using R programming, the project applies statistical techniques to examine data characteristics, test stationarity, identify suitable ARIMA model specifications, evaluate model performance, and generate forecasts for future stock price observations.

## 2. Problem Statement

This analysis aims to address the following questions:

- How do Unilever Indonesia's historical stock prices fluctuate over the observation period?
- Is the stock price time series stationary?
- What differencing transformation is required to achieve stationarity?
- Which ARIMA model specifications provide suitable representations of the time series?
- How well does the fitted model capture historical stock price patterns?
- What are the forecasted stock price values for the next 30 observations?

## 3. Project Objectives

- Explore and visualize historical stock price movements.
- Examine time series stationarity using the Augmented Dickey-Fuller (ADF) test.
- Identify potential ARIMA model specifications using ACF and PACF plots.
- Compare candidate models using Akaike Information Criterion (AIC) and Bayesian Information Criterion (BIC).
- Evaluate model residuals and forecasting accuracy.
- Generate forecasts for the next 30 observations.

## 4. Skills Demonstrated

- Data Importing and Preparation
- Data Cleaning and Transformation
- Exploratory Data Analysis (EDA)
- Time Series Analysis
- Stationarity Testing
- Autocorrelation Analysis
- ARIMA Model Identification and Estimation
- Statistical Hypothesis Testing
- Model Diagnostics and Evaluation
- Time Series Forecasting
- Data Visualization using R

## 5. Dataset Overview

The project uses historical stock price data of PT Unilever Indonesia Tbk.

| Attribute | Description |
|---|---|
| Company | PT Unilever Indonesia Tbk |
| Data Type | Historical Stock Price |
| Main Variable | Price |
| Analysis Method | Time Series Analysis |
| Forecasting Model | ARIMA |
| Programming Language | R |

The primary variable analyzed is the historical stock price (`Price`), which is converted into a numerical format before further analysis.

## 6. Tools & Technologies

| Tool / Package | Purpose |
|---|---|
| R Programming | Statistical analysis and forecasting |
| `tseries` | Stationarity testing using ADF |
| `forecast` | ARIMA modeling, forecasting, and accuracy evaluation |
| Base R | Data preparation, statistical calculations, and visualization |

## 7. Methodology

The analysis follows a structured time series modeling workflow.

### 7.1 Data Importing and Preparation

The historical stock price dataset is imported into R using `read.csv()`.

The `Price` variable is converted into numerical format by removing comma separators using `gsub()` and `as.numeric()`.

Descriptive statistics are then calculated to understand the distribution of stock prices.

### 7.2 Exploratory Data Analysis (EDA)

The original stock price series is visualized using time series plots.

This step provides an initial understanding of historical price movements, fluctuations, and potential patterns.

### 7.3 Stationarity Testing

The Augmented Dickey-Fuller (ADF) test is applied to examine whether the original time series is stationary.

If the original series is non-stationary, first-order differencing is applied to transform the data.

The ADF test is then performed again on the differenced series to evaluate whether stationarity has been achieved.

### 7.4 ARIMA Model Identification

Autocorrelation Function (ACF) and Partial Autocorrelation Function (PACF) plots are used to examine the autocorrelation structure of the time series.

Both original and differenced series are explored to support the identification of potential ARIMA model specifications.

### 7.5 Model Selection and Estimation

The `auto.arima()` function is used to explore potential ARIMA specifications.

Several candidate models are also estimated and compared:

- ARIMA(2,1,2)
- ARIMA(0,1,0)
- ARIMA(1,1,0)
- ARIMA(0,1,1)
- ARIMA(1,1,1)

Model comparisons are conducted using:

- **Akaike Information Criterion (AIC):** Evaluates model fit while accounting for model complexity.
- **Bayesian Information Criterion (BIC):** Evaluates model fit with a complexity penalty.

The ARIMA(0,1,0) specification is explicitly fitted in the analysis script.

### 7.6 Model Diagnostics

Residual diagnostics are conducted to examine the adequacy of the fitted model.

The evaluation includes:

- Residual diagnostic plots using `tsdiag()`.
- Residual mean testing using a two-sided one-sample t-test.
- Inspection of residual behavior to identify potential patterns that remain unexplained by the model.

### 7.7 Model Evaluation

Forecasting accuracy is evaluated using the `accuracy()` function from the `forecast` package.

This provides statistical measures to assess the model's fitted performance.

### 7.8 Forecasting

The fitted ARIMA model is used to generate forecasts for the next 30 observations using the `forecast()` function.

The forecasting results are visualized alongside the fitted historical values to illustrate the model's projections.

## 8. ARIMA Model

The Autoregressive Integrated Moving Average (ARIMA) model is used to analyze and forecast time series data.

An ARIMA model is generally represented as:

**ARIMA(p, d, q)**

Where:

- `p`: Autoregressive (AR) order.
- `d`: Degree of differencing.
- `q`: Moving Average (MA) order.

The project explores several candidate specifications with a differencing order of one (`d = 1`) to accommodate non-stationarity in the original stock price series.

## 9. Analysis Outputs

The project produces several analytical outputs:

| Analysis Stage | Output |
|---|---|
| Data Exploration | Descriptive statistics and historical price plots |
| Stationarity Testing | ADF test results |
| Model Identification | ACF and PACF plots |
| Model Comparison | AIC and BIC values |
| Model Diagnostics | Residual diagnostic plots and statistical tests |
| Model Evaluation | Forecast accuracy metrics |
| Forecasting | 30-observation stock price forecast |

## 10. Conclusion

This project demonstrates the application of time series analysis and ARIMA modeling to historical stock price data of PT Unilever Indonesia Tbk.

Through exploratory data analysis, stationarity testing, model identification, model comparison, residual diagnostics, and forecasting, the project provides a structured approach to analyzing historical stock price movements and generating statistical forecasts.

The project strengthens practical skills in statistical programming, time series modeling, model evaluation, and forecasting using R.

## 11. Project Contents

The repository contains the following project deliverables:

- `README.md` — Project documentation.
- `dataset` — Historical stock price dataset.
- `Code` — R scripts for data preparation, analysis, ARIMA modeling, and forecasting.
- `documentation` — Detailed project report in PDF format.
- `outputs/` — Visualization and forecasting results.

---

**Project Category:** Data Analytics & Statistical Modeling  
**Tools:** R Programming  
**Packages:** `tseries`, `forecast`  
**Company:** PT Unilever Indonesia Tbk  
**Method:** ARIMA Time Series Forecasting

*Note: This project is intended for educational and statistical analysis purposes. Forecasts are model-based estimates and should not be interpreted as guaranteed future stock prices or investment recommendations.*
