This project employs the ARIMA (Autoregressive Integrated Moving Average) model to forecast the daily stock prices of PT Unilever Indonesia Tbk based on historical data patterns. By applying a Time Series Analysis approach, I addressed non-stationary data trends through differencing and captured linear relationships to generate accurate short-term price projections for informed investment decision-making.

Tech Stack & Tools:
1. Language: R (RStudio)
2. Key Libraries: forecast, tseries
3. Methods: Augmented Dickey-Fuller (ADF) Test, Differencing, AIC/BIC Optimization

Key Highlights:
1. Data Preparation: Menggunakan uji Augmented Dickey-Fuller (ADF) untuk mengecek stasioneritas dan menerapkan differencing satu kali (d=1) untuk menstabilkan tren data
2. Model Selection: Mengidentifikasi parameter optimal melalui analisis plot ACF dan PACF serta pemilihan otomatis menggunakan fungsi auto.arima()
3. Best Model: Model ARIMA (0,1,0) with drift terpilih sebagai model terbaik berdasarkan nilai AIC (3844.078) dan BIC (3847.924) terendah

Performance & Results:
1. High Precision: The model achieved exceptional accuracy with a MAPE (Mean Absolute Percentage Error) of 2.05% and an RMSE of 62.29, indicating minimal prediction error
2. Actionable Forecasting: Successfully projected a stable price target of 3,550 for a 30-day horizon, providing a reliable quantitative baseline for investors to manage market volatility and risk
