Basically copied from: [here](https://github.com/Jedward23/Tmux-Orchestrator)

# Claude Orchestrator

An AI-powered tmux session management system where Claude acts as the orchestrator for multiple Claude agents across tmux sessions, managing codebases and keeping development moving forward 24/7.

## Quick Start

```bash
# Clone this repository
git clone <repository-url>
cd claude-orchestrator

# Run setup (requires tmux, python3, bc)
make setup

# Source configuration
source config.env

# You're ready to go!
```

## What is this?

The Claude Orchestrator is a sophisticated system for managing multiple AI agents (Claude instances) across tmux sessions. It enables:

- **Multi-agent coordination**: Deploy Claude agents as developers, project managers, QA engineers, etc.
- **Automated session management**: Create and manage tmux sessions with specific roles
- **Cross-project coordination**: Manage multiple development projects simultaneously
- **Continuous oversight**: Schedule check-ins and maintain project momentum
- **Quality assurance**: Built-in protocols for code review and testing

## Features

- 🤖 **Agent Deployment**: Create specialized Claude agents for different roles
- 📋 **Project Management**: Built-in PM agents with quality standards
- 🔄 **Communication Protocols**: Structured messaging between agents
- ⏰ **Scheduling System**: Automated check-ins and oversight
- 🛠️ **Utility Scripts**: Tools for tmux management and agent communication
- 📊 **Monitoring**: Track agent progress and project status

## Setup

For detailed setup instructions, see [SETUP.md](SETUP.md).

**Prerequisites:**
- tmux
- Python 3.x
- bc (calculator)
- bash

**Quick setup:**
```bash
make setup
source config.env
```

## Documentation

- **[SETUP.md](SETUP.md)** - Detailed setup instructions
- **[CLAUDE.md](CLAUDE.md)** - Complete system documentation and protocols
- **config.env** - Your user-specific configuration (generated during setup)

## Core Tools

After setup, you'll have access to:

- `send-claude-message.sh` - Send messages to Claude agents in tmux
- `schedule_with_note.sh` - Schedule orchestrator check-ins
- `config.env` - Environment configuration

## Key Concepts

### Agent Hierarchy
```
                    Orchestrator (You)
                    /              \
            Project Manager    Project Manager
           /      |       \         |
    Developer    QA    DevOps   Developer
```

### Communication Model
- **Hub-and-spoke**: Agents report to PMs, PMs report to Orchestrator
- **Structured messaging**: Use templates for consistency
- **Quality first**: Never compromise on standards

### Git Discipline
- **Auto-commit every 30 minutes**
- **Feature branch workflow**
- **Meaningful commit messages**
- **Never work >1 hour without committing**

## Usage Examples

### Deploy a Team for a New Project
```bash
# Start a new project
make setup
source config.env

# Create session and deploy agents (see CLAUDE.md for details)
# The orchestrator helps you set up agents and coordinate work
```

### Send Messages to Agents
```bash
# Send status request
send-claude-message.sh project:0 "STATUS UPDATE: What's your progress?"

# Coordinate between agents
send-claude-message.sh backend:0 "Frontend needs the /api/users endpoint"
```

### Schedule Check-ins
```bash
# Check on progress in 15 minutes
schedule_with_note.sh 15 "Check deployment status" project:0
```

### Monitor Worker Status
```bash
# Check all tmux sessions
tmux list-sessions

# Check all windows across sessions
tmux list-windows -a

# Capture recent output from a worker
tmux capture-pane -t session:window -p | tail -10
```

## Directory Structure

```
claude-orchestrator/
├── README.md              # This file
├── SETUP.md               # Setup instructions
├── CLAUDE.md              # Main documentation
├── Makefile               # Setup automation
├── config.env             # Your configuration (generated)
├── send-claude-message.sh # Message sending utility
├── schedule_with_note.sh  # Scheduling utility
└── next_check_note.txt    # Scheduler notes file
```

## Contributing

This is a personal orchestration system, but feel free to adapt it for your needs. The key principles are:

1. **Quality First**: Never compromise on code quality
2. **Clear Communication**: Use structured messaging
3. **Systematic Approach**: Follow established protocols
4. **Continuous Oversight**: Maintain project momentum

## License

[Add your preferred license here]

---

*For complete documentation and advanced usage, see [CLAUDE.md](CLAUDE.md)*
