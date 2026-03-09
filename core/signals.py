def flash_crash(df):

    latest = df.iloc[-1]
    score = 0

    if abs(latest["Returns"]) > 0.02:
        score += 2

    if latest["Volatility"] > df["Volatility"].mean() * 2:
        score += 2

    if latest["Volume_Spike"] > 3:
        score += 2

    if latest["VWAP_Dev"] > 0.02:
        score += 2

    return min(score * 12, 100)


def trading_signal(pred, price, rsi):

    if pred > price * 1.01 and rsi < 70:
        return "BUY"

    elif pred < price * 0.99 and rsi > 30:
        return "SELL"

    return "HOLD"