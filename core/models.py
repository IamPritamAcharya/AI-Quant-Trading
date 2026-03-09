import torch
import torch.nn as nn
import numpy as np


class TransformerModel(nn.Module):

    def __init__(self, input_dim=4):

        super().__init__()

        self.embed = nn.Linear(input_dim, 32)

        encoder = nn.TransformerEncoderLayer(
            d_model=32,
            nhead=4
        )

        self.transformer = nn.TransformerEncoder(
            encoder,
            num_layers=2
        )

        self.fc = nn.Linear(32, 1)

    def forward(self, x):

        x = self.embed(x)

        x = self.transformer(x)

        return self.fc(x[-1])


def train_transformer(df):

    model = TransformerModel()

    optimizer = torch.optim.Adam(model.parameters(), lr=0.001)

    loss_fn = nn.MSELoss()

    X = torch.tensor(
        df[["RSI","MACD","Returns","Volatility"]].values,
        dtype=torch.float32
    )

    y = torch.tensor(
        df["Returns"].values,
        dtype=torch.float32
    )

    for _ in range(30):

        optimizer.zero_grad()

        out = model(X.unsqueeze(1))

        loss = loss_fn(out.squeeze(), y[-1])

        loss.backward()

        optimizer.step()

    return model

def predict_price(model, df):

    X = torch.tensor(
        df[["RSI","MACD","Returns","Volatility"]].values,
        dtype=torch.float32
    )

    pred_return = model(X.unsqueeze(1)).detach().numpy()

    pred_return = float(np.ravel(pred_return)[-1])

    current_price = df["Close"].iloc[-1]

    predicted_price = current_price * (1 + pred_return)

    return float(predicted_price)