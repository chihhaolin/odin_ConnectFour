# Connect Four - Project Overview

A Command Line Interface (CLI) implementation of the classic Connect Four game, built with Ruby. This project follows Object-Oriented Programming (OOP) principles and Test-Driven Development (TDD) practices.

## Project Structure

- `lib/`: Contains the core game logic classes.
  - `player.rb`: Simple data class for player information (name, token).
  - `board.rb`: Manages the 7x6 grid, piece dropping logic, and win condition checking.
  - `game.rb`: Orchestrates the game flow, player turns, and CLI interactions.
- `spec/`: RSpec test suite for unit and integration testing.
- `docs/`: Design specifications and development tasks.
- `main.rb`: Entry point to start the game.

## Core Logic & Architecture

### Grid Implementation
The board uses a **Column-based Array** structure:
```ruby
@grid = Array.new(7) { [] }
```
- Each sub-array represents a column.
- Dropping a piece is a simple `push` operation, naturally simulating gravity as tokens stack from the bottom (index 0).

### Win Detection Algorithm
Instead of scanning the entire board, the system checks for a win only from the **last dropped token's position** in four directions:
1.  **Vertical**: Checks the current column for 4 consecutive identical tokens.
2.  **Horizontal**: Scans the current row across all columns.
3.  **Diagonal (/)**: Checks from bottom-left to top-right.
4.  **Diagonal (\)**: Checks from top-left to bottom-right.

## Building and Running

### Prerequisites
- Ruby installed.
- Bundler installed.

### Setup
```bash
bundle install
```

### Run the Game
```bash
ruby main.rb
```

### Run Tests
```bash
bundle exec rspec
```
For detailed test output:
```bash
bundle exec rspec --format documentation
```

## Development Conventions

- **TDD (Test-Driven Development)**: Always write or update tests in `spec/` before implementing new features or fixing bugs.
- **Naming**: Use snake_case for methods and variables, PascalCase for classes.
- **Emoji Tokens**: The game defaults to `🔴` and `🟡` for player tokens. Ensure your terminal supports Unicode/Emoji for the best experience.
- **Board Display**: The `Board#display` method handles rendering the column-based grid into a row-based visual layout for the terminal.
