import gymnasium as gym
import numpy as np
from stable_baselines3 import PPO


class TradingEnv(gym.Env):

    def __init__(self, df):

        super().__init__()

        self.df = df.reset_index()

        self.idx = 0

        self.position = 0

        self.action_space = gym.spaces.Discrete(3)

        self.observation_space = gym.spaces.Box(
            low=-np.inf,
            high=np.inf,
            shape=(4,)
        )

    def reset(self, seed=None, options=None):

        self.idx = 0

        self.position = 0

        return self._obs(), {}

    def _obs(self):

        row = self.df.iloc[self.idx]

        return np.array([
            row["RSI"],
            row["MACD"],
            row["Returns"],
            row["Volatility"]
        ])

    def step(self, action):

        prev_position = self.position

        self.position = action - 1

        reward = self.df.iloc[self.idx]["Returns"] * self.position

        reward -= 0.001 * abs(self.position - prev_position)

        self.idx += 1

        done = self.idx >= len(self.df) - 1

        return self._obs(), reward, done, False, {}


def train_rl(df):

    env = TradingEnv(df)

    model = PPO("MlpPolicy", env, verbose=0)

    model.learn(total_timesteps=2000)

    return model