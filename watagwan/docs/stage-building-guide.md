# How to Build Stages in Studio

## Workspace folder structure expected by scripts

```
Workspace/
├── Checkpoints/
│   ├── Stage_1    ← named exactly like this
│   ├── Stage_2
│   └── Stage_3
└── KillBricks/
    └── KillBrick  ← lava/void parts go here
```

## Adding a new stage

1. Add a Part or SpawnLocation to `Workspace > Checkpoints`
2. Name it `Stage_X` (e.g. Stage_2, Stage_3)
3. Build your obstacle section between checkpoints
4. Drop any kill parts into `Workspace > KillBricks`

## Tips
- Anchor ALL parts (Anchored = true) or they fall when the game starts
- Use Neon material for kill bricks so players can spot them
- Keep early stages simple — 3 jumps max per section
- Press F5 often to test
