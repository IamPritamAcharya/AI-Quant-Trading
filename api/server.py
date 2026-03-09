from fastapi import FastAPI
from core.data import get_data
from core.models import train_transformer, predict_price
from core.signals import flash_crash, trading_signal
from core.backtest import backtest
from core.rl_agent import train_rl
from core.portfolio import risk_parity
from ai.gemini import generate_ai_decision
import pandas as pd

app = FastAPI()

stocks = ["AAPL","MSFT","GOOGL","AMZN","TSLA"]

@app.get("/analyze/{ticker}")
def analyze(ticker: str):

    df = get_data(ticker)

    if df.empty:
        return {"error": "No data"}

    model = train_transformer(df)

    pred = predict_price(model, df)

    price = float(df["Close"].iloc[-1])

    rsi = float(df["RSI"].iloc[-1])

    crash = flash_crash(df)

    signal = trading_signal(pred, price, rsi)

    sharpe, max_dd, equity = backtest(df)

    return {
        "ticker": ticker,
        "price": price,
        "predicted_price": pred,
        "crash_risk": crash,
        "signal": signal,
        "sharpe": sharpe,
        "max_drawdown": max_dd,
        "prices": df["Close"].tolist(),
        "equity_curve": equity.tolist()
    }


@app.get("/scanner")
def scanner():

    results = []

    for s in stocks:

        df = get_data(s)

        if df.empty:
            continue

        crash = flash_crash(df)

        latest = df.iloc[-1]

        results.append({
            "stock":s,
            "price":float(latest["Close"]),
            "rsi":float(latest["RSI"]),
            "crash_risk":crash
        })

    return results


@app.get("/portfolio")
def portfolio():

    returns = pd.DataFrame()

    for s in stocks:

        df = get_data(s)

        if not df.empty:
            returns[s] = df["Returns"]

    weights = risk_parity(returns.dropna())

    return dict(zip(returns.columns,weights.tolist()))


@app.get("/ai/{ticker}")
def ai_decision(ticker:str):

    df = get_data(ticker)

    model = train_transformer(df)

    pred = predict_price(model,df)

    price = float(df["Close"].iloc[-1])

    rsi = float(df["RSI"].iloc[-1])

    crash = flash_crash(df)

    signal = trading_signal(pred,price,rsi)

    decision = generate_ai_decision(price,pred,crash,signal)

    return {"decision":decision}