# AI Quant Trading Platform

An AI-powered quantitative trading platform for real-time market analysis, price prediction, trading signal generation, and portfolio optimization. The system integrates machine learning models, technical indicators, reinforcement learning, and mobile visualization to provide a complete trading analytics environment.

The platform consists of three main components:

* A **FastAPI backend** that performs market data processing, model inference, and portfolio optimization.
* A **Streamlit dashboard** for rapid visualization and testing.
* A **Flutter mobile application** for real-time monitoring and analysis.

Market data is fetched from Yahoo Finance and processed using quantitative finance techniques and machine learning models.

---

# System Architecture

```
Yahoo Finance Market Data
            |
            v
        FastAPI Backend
    (AI Models + Indicators)
            |
            v
        Public API
        (ngrok tunnel)
            |
     ---------------------
     |                   |
     v                   v
Streamlit Dashboard   Flutter Mobile App
```

The backend performs all computation while the frontend applications focus on visualization and interaction.

---

# Features

## Market Data Processing

* Fetches live and historical stock data from Yahoo Finance
* Uses 5-minute interval market data over a 30-day window
* Computes multiple technical indicators

## Technical Indicators

The system computes several indicators used in quantitative trading:

* Relative Strength Index (RSI)
* Moving Average Convergence Divergence (MACD)
* Volatility
* Volume spike detection
* Volume Weighted Average Price (VWAP)
* VWAP deviation

These features are used as inputs to machine learning models and trading logic.

---

## Price Prediction Model

A **Transformer-based neural network** is used to predict short-term price movements.

Inputs to the model include:

* RSI
* MACD
* Returns
* Volatility

The model predicts expected return and converts it into a predicted future price.

---

## Trading Signal Engine

Based on the predicted price and indicators, the system generates trading signals:

* **BUY** when predicted price is significantly higher than current price
* **SELL** when predicted price is significantly lower
* **HOLD** when no strong signal exists

This logic mimics simplified institutional trading strategies.

---

## Flash Crash Detection

The platform estimates crash probability using multiple risk signals:

* Large price returns
* Sudden volatility increase
* Volume spikes
* VWAP deviation

A risk score between **0 and 100** is computed to indicate potential market instability.

---

## Backtesting Engine

The backtesting module evaluates strategy performance using historical returns.

Metrics computed include:

* Sharpe Ratio
* Maximum Drawdown
* Equity Curve

The equity curve shows cumulative portfolio growth over time.

---

## Portfolio Optimization

The system includes a **risk parity portfolio optimizer**.

Steps involved:

1. Calculate covariance matrix of asset returns
2. Compute asset volatility
3. Allocate weights inversely proportional to volatility

This ensures each asset contributes similar risk to the overall portfolio.

Example output:

```
AAPL   22.74%
MSFT   22.74%
GOOGL  19.55%
AMZN   16.43%
TSLA   18.54%
```

---

## Reinforcement Learning Trading Agent

A custom trading environment is built using **Gymnasium**.

The RL agent is trained using **Proximal Policy Optimization (PPO)** from Stable-Baselines3.

The agent learns to take actions:

* Buy
* Sell
* Hold

based on market state features.

---

## AI Market Insight Generation

The system integrates **Google Gemini API** to generate natural language trading insights.

The AI model analyzes:

* Current price
* Predicted price
* Crash probability
* Trading signal

and generates market commentary for the user.

---

# Mobile Application

A Flutter mobile application provides a real-time trading dashboard.

The mobile app displays:

* Live stock price
* Predicted price
* Trading signal
* Crash risk indicator
* Price chart
* Equity curve
* Portfolio allocation weights

The mobile application communicates with the backend through REST APIs exposed via FastAPI.

---

# Technology Stack

## Backend

* Python
* FastAPI
* PyTorch
* Stable-Baselines3
* Gymnasium
* Pandas
* NumPy
* TA-Lib / ta
* yfinance

## Web Dashboard

* Streamlit
* Plotly

## Mobile Application

* Flutter
* Dart
* fl_chart

## AI Integration

* Google Gemini API

---

# API Endpoints

The backend exposes the following endpoints.

### Analyze Stock

```
GET /analyze/{ticker}
```

Returns:

* current price
* predicted price
* crash risk
* trading signal
* Sharpe ratio
* equity curve
* price history

---

### Multi-Stock Scanner

```
GET /scanner
```

Scans multiple stocks and returns price, RSI, and crash risk.

---

### Portfolio Optimization

```
GET /portfolio
```

Returns optimized asset allocation weights.

---

### AI Decision System

```
GET /ai/{ticker}
```

Returns AI-generated market analysis and trading recommendation.

---

# Running the Backend

Create a virtual environment:

```
python -m venv venv
source venv/bin/activate
```

Install dependencies:

```
pip install -r requirements.txt
```

Run the backend server:

```
uvicorn api.server:app --reload
```

The API will run on:

```
http://localhost:8000
```

---

# Exposing API for Mobile Testing

To access the backend from the mobile app, the API can be exposed using ngrok.

```
ngrok http 8000
```

This generates a public URL that the Flutter application can connect to.

---

# Running the Streamlit Dashboard

```
streamlit run dashboard/app_streamlit.py
```

This launches the web dashboard for interactive analysis.

---

# Project Structure

```
AI-Quant-Trading-Platform

api/
    server.py

core/
    data.py
    models.py
    signals.py
    backtest.py
    portfolio.py
    rl_agent.py

ai/
    gemini.py

dashboard/
    app_streamlit.py

flutter_app/
    lib/
    android/
    ios/

requirements.txt
README.md
```

---

# Author

Aarif
Aadil
Saswat
Subhasmita
Pritam
