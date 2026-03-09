import streamlit as st
from streamlit_autorefresh import st_autorefresh
import pandas as pd
import plotly.graph_objects as go
from datetime import datetime

from core.data import get_data
from core.models import train_transformer, predict_price
from core.signals import flash_crash, trading_signal
from core.backtest import backtest
from core.portfolio import risk_parity
from core.rl_agent import train_rl
from ai.gemini import generate_ai_decision


# PAGE CONFIG

st.set_page_config(layout="wide")

st.title("🚀 AI Quant Trading Platform")


# SIDEBAR SETTINGS

st.sidebar.header("⚡ Live Settings")

refresh_sec = st.sidebar.slider(
    "Refresh Interval (seconds)",
    min_value=5,
    max_value=60,
    value=15
)

st_autorefresh(interval=refresh_sec * 1000, key="live_refresh")

st.sidebar.success(f"Live Updates Running 🔴 ({refresh_sec}s)")

if st.sidebar.button("🔄 Refresh Now"):
    st.cache_data.clear()
    st.rerun()


# STOCK LIST

stocks = ["AAPL", "MSFT", "GOOGL", "AMZN", "TSLA"]

selected = st.selectbox("Select Stock", stocks)


# DATA

df = get_data(selected)

if df.empty:
    st.warning("No data available")
    st.stop()


latest_price = df["Close"].iloc[-1]


# MODEL

model_tf = train_transformer(df)

pred_price = predict_price(model_tf, df)


# SIGNALS

crash_prob = flash_crash(df)

signal = trading_signal(
    pred_price,
    latest_price,
    df["RSI"].iloc[-1]
)


# BACKTEST

sharpe, max_dd, equity = backtest(df)


# METRICS

col1, col2, col3, col4, col5 = st.columns(5)

col1.metric("Live Price", round(latest_price, 2))
col2.metric("Predicted Price", round(pred_price, 2))
col3.metric("Crash Risk %", crash_prob)
col4.metric("Signal", signal)
col5.metric("Sharpe", round(sharpe, 2))


st.caption(f"Last Updated: {datetime.now().strftime('%H:%M:%S')}")


# PRICE CHART

st.subheader("📈 Price & Prediction")

fig = go.Figure()

fig.add_trace(
    go.Scatter(
        x=df.index,
        y=df["Close"],
        name="Price"
    )
)

fig.add_trace(
    go.Scatter(
        x=[df.index[-1]],
        y=[pred_price],
        mode="markers",
        marker=dict(size=12),
        name="Prediction"
    )
)

st.plotly_chart(fig, use_container_width=True)


# EQUITY CURVE

st.subheader("📊 Equity Curve")

fig2 = go.Figure()

fig2.add_trace(
    go.Scatter(
        x=df.index[:len(equity)],
        y=equity
    )
)

st.plotly_chart(fig2, use_container_width=True)


# SCANNER

st.subheader("🔍 Multi Stock Scanner")

results = []

for s in stocks:

    data = get_data(s)

    if data.empty:
        continue

    crash = flash_crash(data)

    latest = data.iloc[-1]

    results.append({
        "Stock": s,
        "Price": latest["Close"],
        "RSI": latest["RSI"],
        "Crash Risk %": crash
    })

st.dataframe(pd.DataFrame(results))


# PORTFOLIO

st.subheader("📊 Portfolio Optimizer")

returns = pd.DataFrame()

for s in stocks:

    data = get_data(s)

    if not data.empty:
        returns[s] = data["Returns"]

weights = risk_parity(returns.dropna())

st.dataframe(pd.DataFrame({
    "Stock": returns.columns,
    "Weight": weights
}))


# RL

st.subheader("🤖 RL Agent")

if st.button("Train RL Agent"):
    train_rl(df)
    st.success("RL Agent Trained")


# GENAI

st.subheader("🧠 AI Decision System")

if st.button("🧠 Generate AI Decision"):

    with st.spinner("AI is analyzing market..."):

        decision = generate_ai_decision(
            latest_price,
            pred_price,
            crash_prob,
            signal
        )

        st.success("AI Decision Generated ✅")

        st.write(decision)