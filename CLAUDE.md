# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## MCP

Daisy UI - context7 - get-library-docs (MCP)(context7CompatibleLibraryID: "/saadeghi/daisyui")

## Project Overview

Railsteroid Starter is a modern Ruby on Rails 8.0+ starter template featuring Tailwind CSS with daisyUI, Stimulus for interactivity, and Devise for authentication. It provides a solid foundation for building modern web applications with an elegant, responsive design system.

## Development Commands

### Server Management

```bash
# Start the development server
bin/dev

# Start Rails server only
bin/rails server

# Start Rails console
bin/rails console
```

### Database Operations

```bash
# Run migrations
bin/rails db:migrate

# Reset database (drop, create, migrate, seed)
bin/rails db:reset

# Seed database
bin/rails db:seed

# Check migration status
bin/rails db:migrate:status
```

### Testing

```bash
# Run all tests
bin/rails test

# Run specific test file
bin/rails test test/models/user_test.rb

# Run system tests
bin/rails test:system
```

### Asset Management

```bash
# Build Tailwind CSS
bin/rails tailwindcss:build

# Watch Tailwind CSS changes
bin/rails tailwindcss:watch

# Precompile assets
bin/rails assets:precompile
```

### Code Quality

```bash
# Run RuboCop (Rails Omakase style)
bundle exec rubocop

# Auto-fix RuboCop violations
bundle exec rubocop -a

# Run Brakeman security scan
bundle exec brakeman
```

## Architecture

### Models

- **User**: Devise-based authentication with username and invitation token functionality

### Controllers

- **HomeController**: Landing page controller showcasing the starter template features

### Interactive Features

- **Stimulus Controllers**:
  - `theme_controller.js`: Theme switching functionality for dark/light mode
  - `hello_controller.js`: Example Stimulus controller for demonstration

### Database

- Uses SQLite3 for development and testing
- Solid Cache, Solid Queue, and Solid Cable for modern Rails infrastructure
- Devise for authentication with custom username field

### Frontend Stack

- **Stimulus**: For interactive JavaScript components
- **Turbo**: For SPA-like navigation
- **Tailwind CSS**: Modern utility-first CSS framework
- **daisyUI**: Beautiful component library for Tailwind CSS
- **Importmap**: For JavaScript module management

### Key Features

- Modern responsive design with Tailwind CSS and daisyUI
- User authentication system with Devise
- Theme switching functionality (dark/light mode)
- Clean, organized layout system
- Ready-to-use UI components
- Mobile-first responsive design

## Development Guidelines

### Testing Strategy

- Uses standard Rails testing with parallel execution
- Fixtures for test data setup
- System tests with Capybara and Selenium WebDriver

### Code Organization

- Standard Rails MVC structure
- Stimulus controllers in `app/javascript/controllers/`
- Clean separation of concerns with organized layouts
- Reusable UI components and helpers

### Configuration

- Devise configured for user authentication
- Tailwind CSS with daisyUI theme system
- Importmap for JavaScript dependencies
- Theme switching with CSS custom properties

## Dependencies

### Core Rails Stack

- Rails 8.0.2+
- Puma web server
- SQLite3 database

### Frontend

- Stimulus and Turbo (Hotwire)
- Tailwind CSS with daisyUI
- Importmap Rails

### Infrastructure

- Solid Cache/Queue/Cable for Rails infrastructure
- Devise for authentication
- Kamal for deployment
- Docker support included

### Development Tools

- RuboCop Rails Omakase for code style
- Brakeman for security analysis
- Debug gem for debugging
- Web Console for development
