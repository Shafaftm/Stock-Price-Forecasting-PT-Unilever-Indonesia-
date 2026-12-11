#=============Upload Data
dataa <- read.csv("C:/Users/safa/Downloads/Unilever Indonesia Stock Price History
(3).csv")
head(dataa)

#=============Eksplorasi Data
class(data)
str(dataa$Price)
dataa$Price <- as.numeric(gsub(",", "", dataa$Price))
describe(dataa$Price)
#Plot Data Asli
ts_data <- ts(dataa$Price, frequency = 1)
plot(ts_data, main = "Grafik Saham PT Unilever Indonesia",
     ylab="Harga", xlab="waktu")
ts.plot(ts_data)

#=============Uji Stasioner dan Plot Data Setelah Differencing
library(tseries)
adf.test(ts_data)
adf.test(diff(ts_data))
plot(diff(ts_data))

#=============Identifikasi MOdel
acf(ts_data)
pacf(ts_data)
#ACF dan PACF untuk data stasioner
acf(diff(ts_data))
pacf(diff(ts_data))

#=============Pemilihan Data Terbaik
library(forecast)
databaik <- auto.arima(ts_data, trace=T)
model <- arima(ts_data, order=c(0,1,0))
summary(model)

#AIC DAN BIC
model_212 <- arima(ts_data, order=c(2,1,2))
AIC(model_212)
BIC(model_212)

model_010 <- arima(ts_data, order=c(0,1,0))
AIC(model_010)
BIC(model_010)

model_110 <- arima(ts_data, order=c(1,1,0))
AIC(model_110)
BIC(model_110)

model_011 <- arima(ts_data, order=c(0,1,1))
AIC(model_011)
BIC(model_011)

model_111 <- arima(ts_data, order=c(1,1,1))
AIC(model_111)
BIC(model_111)

#Tes autokorelasi
tsdiag(model)

#Menyimpan residual/sisaan tiap model
resid <- model$residuals

#uji nilai tengah residual
t.test(resid, mu=0, alternative="two.sided")

#================Evaluasi Data
accuracy(model)

#================Ramalan dan Plot data dengan ARIMA
fit_data <- fitted(model)
ramalan <- forecast(model, h=30)
print(ramalan)
plot(ramalan, main="Ramalan 30 hari kedepan Harga Saham PT Unilever Indonesia Tbk",
     xlab="Hari", ylab="Harga penutupan")
lines(fit.data, col="blue")
