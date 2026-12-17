# l8db apt repository

```sh
sudo install -d -m 0755 /etc/apt/keyrings
curl -fsSL https://leon-achteresch.github.io/apt/l8db.gpg | sudo tee /etc/apt/keyrings/l8db.gpg >/dev/null
echo "deb [arch=amd64 signed-by=/etc/apt/keyrings/l8db.gpg] https://leon-achteresch.github.io/apt stable main" | sudo tee /etc/apt/sources.list.d/l8db.list
sudo apt update && sudo apt install l8db
```
