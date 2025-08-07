# Claude Orchestrator Setup Guide

Welcome to the Claude Orchestrator! This guide will help you set up the repository on your machine.

## Prerequisites

Before you begin, make sure you have the following installed:

- **tmux** (the core multiplexer)
- **bc** (calculator, used for scheduling)
- **bash** (most shell scripts require bash)

### Installing Prerequisites

#### macOS (using Homebrew)
```bash
brew install tmux bc
```

#### Ubuntu/Debian
```bash
sudo apt update
sudo apt install tmux bc
```

#### CentOS/RHEL/Fedora
```bash
# Fedora
sudo dnf install tmux bc

# CentOS/RHEL
sudo yum install tmux bc
```

## Quick Setup

The easiest way to set up the repository is using the provided Makefile:

```bash
# Clone the repository (or download it)
git clone <repository-url>
cd claude-orchestrator

# Run the complete setup
make setup

# Source the configuration (or add to your shell profile)
source config.env
```

That's it! The setup will:
1. Generate a user-specific configuration file (`config.env`)
2. Check that all dependencies are available
3. Make scripts executable
4. Update paths in scripts to work with your directory structure

## Manual Setup (if Make is not available)

If you can't use Make, here's how to set up manually:

### 1. Generate Configuration
```bash
# Create config.env file
cat > config.env << EOF
# Claude Orchestrator User Configuration
export ORCHESTRATOR_HOME="$(pwd)"
export ORCHESTRATOR_USER="$(whoami)"
export ORCHESTRATOR_DEV_DIR="$HOME/dev"
export ORCHESTRATOR_NOTES_FILE="$(pwd)/next_check_note.txt"
export ORCHESTRATOR_SEND_SCRIPT="$(pwd)/send-claude-message.sh"
export ORCHESTRATOR_SCHEDULE_SCRIPT="$(pwd)/schedule_with_note.sh"
export PATH="$(pwd):\$PATH"
EOF
```

### 2. Make Scripts Executable
```bash
chmod +x send-claude-message.sh
chmod +x schedule_with_note.sh
```

### 3. Source Configuration
```bash
source config.env
```

## Configuration Details

The setup creates a `config.env` file with the following environment variables:

- `ORCHESTRATOR_HOME`: Path to this repository
- `ORCHESTRATOR_USER`: Your username  
- `ORCHESTRATOR_DEV_DIR`: Directory where your development projects are located (defaults to `~/dev`)
- `ORCHESTRATOR_NOTES_FILE`: Path to the notes file used by the scheduler
- `ORCHESTRATOR_SEND_SCRIPT`: Path to the Claude messaging script
- `ORCHESTRATOR_SCHEDULE_SCRIPT`: Path to the scheduling script

### Customizing Paths

If your development projects are not in `~/dev`, edit the `config.env` file:

```bash
# Edit config.env
export ORCHESTRATOR_DEV_DIR="/path/to/your/projects"
```

## Adding to Shell Profile

To make the configuration permanent, add this line to your shell profile:

### For bash (`~/.bashrc` or `~/.bash_profile`)
```bash
echo "source /path/to/claude-orchestrator/config.env" >> ~/.bashrc
```

### For zsh (`~/.zshrc`)
```bash
echo "source /path/to/claude-orchestrator/config.env" >> ~/.zshrc
```

Replace `/path/to/claude-orchestrator` with the actual path to your repository.

## Testing Your Setup

Run the test command to verify everything is working:

```bash
make test-setup
```

Or manually test:

```bash
# Test that scripts are executable
ls -la *.sh

# Test environment variables
echo $ORCHESTRATOR_HOME
echo $ORCHESTRATOR_DEV_DIR

# Test sending a message (requires a tmux session)
tmux new-session -d -s test-session
./send-claude-message.sh test-session:0 "Hello, this is a test!"
tmux capture-pane -t test-session:0 -p
tmux kill-session -t test-session
```

## Usage

After setup, you can use the orchestrator tools:

### Sending Messages to Claude Agents
```bash
# Using the script directly
send-claude-message.sh session:window "Your message here"

# Or with full path (if not in PATH)
$ORCHESTRATOR_SEND_SCRIPT session:window "Your message here"
```

### Scheduling Check-ins
```bash
# Schedule a check in 15 minutes
schedule_with_note.sh 15 "Check agent progress" session:window

# Or use environment variable
$ORCHESTRATOR_SCHEDULE_SCRIPT 15 "Check agent progress" session:window
```

### Monitor Workers with Native tmux
```bash
# Check all sessions and windows
tmux list-sessions
tmux list-windows -a

# Capture output from a specific worker
tmux capture-pane -t session:window -p

# Monitor a worker in real-time
tmux attach -t session:window
```

## Troubleshooting

### Common Issues

1. **"command not found" errors**
   - Make sure you've sourced `config.env`: `source config.env`
   - Check that scripts are executable: `ls -la *.sh`

2. **Path-related errors**
   - Verify `ORCHESTRATOR_HOME` is set correctly: `echo $ORCHESTRATOR_HOME`
   - Make sure you're in the right directory when sourcing config.env

3. **tmux errors**
   - Ensure tmux is installed: `which tmux`
   - Start a tmux session before testing: `tmux new-session -d -s test`

4. **Permission errors**
   - Make scripts executable: `chmod +x *.sh *.py`

### Getting Help

If you encounter issues:

1. Run `make test-setup` to diagnose problems
2. Check that all prerequisites are installed
3. Verify the `config.env` file was generated correctly
4. Look at the main documentation in `CLAUDE.md`

## Next Steps

Once setup is complete:

1. Read the main documentation in `CLAUDE.md`
2. Start experimenting with creating tmux sessions
3. Try the orchestrator workflows described in the documentation
4. Set up your development projects with the new paths

## Makefile Targets Reference

- `make help` - Show available commands
- `make setup` - Complete setup for new users
- `make config` - Generate configuration only
- `make install-deps` - Check dependencies
- `make test-setup` - Test that everything works
- `make clean` - Remove generated files
- `make docs` - Show documentation pointers