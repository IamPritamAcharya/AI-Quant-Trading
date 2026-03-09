import pandas as pd
import yfinance as yf
import ta


def get_data(ticker):

    df = yf.download(
        ticker,
        period="30d",
        interval="5m",
        auto_adjust=True,
        progress=False
    )

    if df is None or df.empty:
        return pd.DataFrame()

    if isinstance(df.columns, pd.MultiIndex):
        df.columns = df.columns.get_level_values(0)

    for col in df.columns:
        df[col] = pd.Series(df[col]).astype(float).values.flatten()

    df.dropna(inplace=True)

    close = pd.Series(df["Close"].values.flatten(), index=df.index)
    volume = pd.Series(df["Volume"].values.flatten(), index=df.index)

    df["RSI"] = ta.momentum.RSIIndicator(close=close).rsi()
    df["MACD"] = ta.trend.MACD(close=close).macd()

    df["Returns"] = close.pct_change()
    df["Volatility"] = df["Returns"].rolling(20).std()

    df["Volume_Spike"] = volume / volume.rolling(20).mean()

    df["VWAP"] = (close * volume).cumsum() / volume.cumsum()
    df["VWAP_Dev"] = abs(close - df["VWAP"]) / df["VWAP"]

    df.dropna(inplace=True)

    return df