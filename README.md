# DASHBOUND – Task 3

**A 2D Precision Platformer | Upstart Game Development Internship**

Dashbound is a 2D platformer developed using **Godot Engine 4** as part of the Upstart Game Development Internship.

The game focuses on precision-based movement, jumping and dashing across futuristic environments filled with obstacles, laser hazards and challenging platform sections.

Task 3 expands the core gameplay by introducing game systems such as player lives, checkpoints, pause functionality, menus and persistent progress saving.

## 🎮 Gameplay Demo

Watch the gameplay demonstration:

[![Dashbound Gameplay](https://img.youtube.com/vi/oxKQ36KS9ho/maxresdefault.jpg)](https://youtu.be/oxKQ36KS9ho)

[Watch Full Gameplay on YouTube](https://youtu.be/oxKQ36KS9ho)

## ✨ Features

### 1. Player Movement
- Responsive horizontal movement.
- Jumping mechanics.
- Forward dash mechanic.
- Precision-based platform navigation.

### 2. Multiple Levels
- Multiple progressively challenging levels.
- Different platform arrangements and obstacle placements.
- Increasing difficulty as the player progresses.

### 3. Lives System
- Players start a new game with 3 lives.
- Losing a life occurs when the player encounters a deadly hazard or falls.
- The current level can be restarted while lives remain.
- Losing all lives results in a Game Over.

### 4. Checkpoint System
- Checkpoints are placed throughout the levels.
- Reaching a checkpoint saves the player's progress.
- Players can continue from their saved checkpoint.

### 5. Main Menu
- Start a new game.
- Continue from previously saved progress.
- Quit the game.

### 6. Pause System
- Pause gameplay using the on-screen pause button.
- Resume gameplay when ready.
- Gameplay elements remain paused while the interface stays accessible.

### 7. Level Progression
- Completion feedback when a level is finished.
- Press Enter to proceed to the next level.
- Player controls are disabled after level completion until progression.

### 8. Persistent Save System
- Uses Godot's `ConfigFile` system.
- Stores the current level and checkpoint position.
- Uses Godot's `user://` directory to maintain save data between game sessions.

## 🕹️ Controls

| Action | Key |
|---|---|
| Move Left | A / Left Arrow |
| Move Right | D / Right Arrow |
| Jump | Space |
| Dash | E |
| Restart | R |
| Next Level | Enter |
| Pause / Resume | On-screen Pause Button |

## 🛠️ Technologies Used

- **Game Engine:** Godot Engine 4
- **Programming Language:** GDScript
- **Gameplay:** 2D Physics and Collision Detection
- **Game Systems:** Scene Management, Signals and Autoload Singleton
- **Save System:** ConfigFile

## 🚀 How to Run

1. Clone or download this repository.
2. Install Godot Engine 4.
3. Open Godot Engine.
4. Select **Import**.
5. Navigate to the downloaded project directory.
6. Select the `project.godot` file.
7. Open the project.
8. Press **F5** to run the game from its configured main scene.

## 💾 Save Data

Dashbound stores persistent progress using Godot's `user://` directory.

The save data contains:
- Current level scene path.
- Checkpoint X-coordinate.
- Checkpoint Y-coordinate.

This allows players to resume their progress across different game sessions.

## 🎯 Project Objective

The objective of Task 3 was to expand the existing platformer into a more complete game by implementing systems that support gameplay progression and persistence.

The project demonstrates the integration of player resource management, scene transitions, menus, pause functionality, checkpoint-based saving and level progression using Godot Engine 4.

## 👨‍💻 Development

Developed as part of the **Upstart Game Development Internship – Task 3**.

**GitHub Repository:**  
https://github.com/venkiviiic-alt/Dashbound_Task2

**Gameplay Video:**  
https://youtu.be/oxKQ36KS9ho
