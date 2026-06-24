# 🏃 Watagwan

A Roblox obstacle course (obby) game built with Lua/Luau.

> Part 1 of 5 in the **Roblox Dev Journey** series — building from obby to FPS, one game at a time.

## 🎮 About
Watagwan is a classic Roblox obby where players jump, dodge, and climb through stages to reach the finish. Simple concept, maximum fun.

## 📁 Project Structure
```
watagwan/
├── src/
│   ├── ServerScriptService/    # Server-side Lua scripts
│   ├── StarterGui/             # UI screens
│   └── StarterPack/            # Player tools
├── assets/                     # Images, icons
├── docs/                       # Dev notes & LinkedIn drafts
└── default.project.json        # Rojo project config
```

## 🛠️ Tools Used
- [Roblox Studio](https://create.roblox.com/) — game engine
- [Rojo](https://rojo.space/) — sync files between VS Code and Studio
- Lua/Luau — scripting language

## 🧠 Skills Learned (Game 1)
- Part placement & anchoring in Studio
- SpawnLocations & Checkpoints
- Kill bricks using `Humanoid:TakeDamage()`
- Basic leaderstats (stage tracking)

## 🚀 How to Run
1. Install [Rojo](https://rojo.space/docs/installation/)
2. Clone this repo
3. Run `rojo serve default.project.json` in this folder
4. Open Roblox Studio and connect via the Rojo plugin

## 📖 Dev Journey
Follow the full build series on LinkedIn: [guanl20](https://linkedin.com/in/guanl20)

---
*Game 1 of 5 — Next up: Clicker Simulator*
