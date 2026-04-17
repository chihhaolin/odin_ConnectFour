# Connect Four - Project Overview (CLI & Web)

A dual-interface implementation of the classic Connect Four game, built with Ruby. This project demonstrates Object-Oriented Programming (OOP) core logic shared between a Command Line Interface (CLI) and a Sinatra-powered Web application.

## Project Structure

- `lib/`: Core game logic shared by both interfaces.
  - `player.rb`: Data class for player info (name, token).
  - `board.rb`: Manages the 7x6 grid, gravity-based logic, and win detection.
- `app.rb`: Sinatra backend serving both HTML and a JSON API.
- `views/`: ERB templates for the web interface.
- `public/`: Static assets (CSS for grid layout, Vanilla JS for AJAX).
- `spec/`: Comprehensive RSpec test suite.
  - `board_spec.rb`: Tests for core game logic.
  - `app_spec.rb`: Tests for Web routes, Sessions, and API contracts.
- `docs/`: Design specifications and TDD task roadmaps.
- `main.rb`: Entry point for the CLI version.

## Core Logic & Architecture

### Shared Engine
The board uses a **Column-based Array** (`Array.new(7) { [] }`) to simulate physics. Both the CLI (`Game` class) and the Web app (`app.rb`) instantiate this `Board` class to handle moves and win checking.

### Web Architecture (Sinatra + AJAX)
- **Stateful Backend**: Uses Sinatra Sessions to persist the `Board` object across stateless HTTP requests.
- **Asynchronous UI**: JavaScript `fetch` API calls the `POST /drop` endpoint to get game updates in JSON without reloading the page.
- **SSR + API**: The server performs Server-Side Rendering (SSR) for the initial page load and serves as a JSON API for subsequent moves.

## Building and Running

### Prerequisites
- Ruby & Bundler installed.

### Setup
```bash
bundle install
```

### Run Web Version (Recommended)
```bash
ruby app.rb
```
Then visit `http://localhost:4567`.

### Run CLI Version
```bash
ruby main.rb
```

### Run All Tests
```bash
bundle exec rspec --format documentation
```

## Development Conventions

- **TDD First**: Core logic changes must be verified in `spec/board_spec.rb`. Web API changes must be verified in `spec/app_spec.rb`.
- **API Contracts**: The `POST /drop` endpoint must return a consistent JSON structure (grid, winner, game_over) to ensure the frontend `app.js` can update the UI.
- **Emoji Support**: Ensure your terminal/browser supports UTF-8 emojis (`🔴`, `🟡`).
