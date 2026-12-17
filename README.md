# Daily Rewards

Preview(s):
<img width="800" height="485" alt="image" src="https://github.com/user-attachments/assets/3d08377b-b952-49e5-8b08-7614d73c919c" />
<img width="675" height="100" alt="image" src="https://github.com/user-attachments/assets/2e5aabcb-0352-4a1b-8593-e31b01e0cf18" />

# What is Daily Rewards?
Daily Rewards is a simple system that allows you to claim a daily reward with streaks built-in. Making it rewarding for players to come back.
`/daily` to claim the daily reward.

# Setup
Drag and drop this resource into the `resources` folder and then add the following lines to your `gameplay.toml`
```toml
[player-commands]
allowed = ["daily", ...]

[grants]
"sixrp.dailyrewards" = ["commands.register", "store", "sessions.read", "economy.admin"]
```
