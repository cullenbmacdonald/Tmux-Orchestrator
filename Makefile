# Claude Orchestrator Setup Makefile
# This Makefile helps set up the repository for any user

SHELL := /bin/bash
USER_HOME := $(HOME)
CURRENT_DIR := $(shell pwd)
PROJECT_NAME := claude-orchestrator

# Default target
.PHONY: help
help:
	@echo "Claude Orchestrator Setup"
	@echo "========================="
	@echo ""
	@echo "Available targets:"
	@echo "  setup          - Complete setup for new users"
	@echo "  config         - Generate user-specific configuration"
	@echo "  install-deps   - Install required dependencies"
	@echo "  test-setup     - Test that setup worked correctly"
	@echo "  clean          - Remove generated configuration files"
	@echo "  help           - Show this help message"
	@echo ""
	@echo "Usage for new users:"
	@echo "  make setup"

.PHONY: setup
setup: config install-deps
	@echo "✅ Setup complete!"
	@echo ""
	@echo "Next steps:"
	@echo "1. Review the generated config.env file"
	@echo "2. Run 'make test-setup' to verify everything works"
	@echo "3. Source the config: source config.env"
	@echo "4. Start using the orchestrator tools"

.PHONY: config
config:
	@echo "🔧 Generating user-specific configuration..."
	@echo "# Claude Orchestrator User Configuration" > config.env
	@echo "# Generated on $$(date)" >> config.env
	@echo "export ORCHESTRATOR_HOME=\"$(CURRENT_DIR)\"" >> config.env
	@echo "export ORCHESTRATOR_USER=\"$$(whoami)\"" >> config.env
	@echo "export ORCHESTRATOR_DEV_DIR=\"$(USER_HOME)/dev\"" >> config.env
	@echo "export ORCHESTRATOR_NOTES_FILE=\"$(CURRENT_DIR)/next_check_note.txt\"" >> config.env
	@echo "export ORCHESTRATOR_SEND_SCRIPT=\"$(CURRENT_DIR)/send-claude-message.sh\"" >> config.env
	@echo "export ORCHESTRATOR_SCHEDULE_SCRIPT=\"$(CURRENT_DIR)/schedule_with_note.sh\"" >> config.env
	@echo ""
	@echo "# Add this directory to PATH for easy script access" >> config.env
	@echo "export PATH=\"$(CURRENT_DIR):\$$PATH\"" >> config.env
	@echo ""
	@echo "✅ Configuration generated in config.env"

.PHONY: install-deps
install-deps:
	@echo "📦 Installing dependencies..."

	@if command -v tmux >/dev/null 2>&1; then \
		echo "✅ tmux found"; \
	else \
		echo "❌ tmux not found. Please install tmux"; \
		echo "  macOS: brew install tmux"; \
		echo "  Ubuntu: sudo apt install tmux"; \
		exit 1; \
	fi
	@if command -v bc >/dev/null 2>&1; then \
		echo "✅ bc found"; \
	else \
		echo "❌ bc (calculator) not found. Please install bc"; \
		echo "  macOS: brew install bc"; \
		echo "  Ubuntu: sudo apt install bc"; \
		exit 1; \
	fi
	@echo "✅ All dependencies are available"

.PHONY: make-scripts-executable
make-scripts-executable:
	@echo "🔧 Making scripts executable..."
	@chmod +x send-claude-message.sh
	@chmod +x schedule_with_note.sh
	@echo "✅ Scripts are now executable"

.PHONY: update-scripts
update-scripts: config
	@echo "🔧 Updating scripts with user-specific paths..."
	@cp schedule_with_note.sh schedule_with_note.sh.backup
	@sed 's|/Users/cmacdonald/dev/claude-orchestrator|$(CURRENT_DIR)|g' schedule_with_note.sh.backup > schedule_with_note.sh
	@chmod +x schedule_with_note.sh
	@echo "✅ Scripts updated with current directory: $(CURRENT_DIR)"

.PHONY: test-setup
test-setup:
	@echo "🧪 Testing setup..."
	@if [ -f config.env ]; then \
		echo "✅ config.env exists"; \
	else \
		echo "❌ config.env missing - run 'make config'"; \
		exit 1; \
	fi
	@if [ -x send-claude-message.sh ]; then \
		echo "✅ send-claude-message.sh is executable"; \
	else \
		echo "❌ send-claude-message.sh not executable"; \
		exit 1; \
	fi
	@if [ -x schedule_with_note.sh ]; then \
		echo "✅ schedule_with_note.sh is executable"; \
	else \
		echo "❌ schedule_with_note.sh not executable"; \
		exit 1; \
	fi

	@echo "🧪 Testing schedule script (dry run)..."
	@echo "Current directory in schedule script:"
	@grep "claude-orchestrator" schedule_with_note.sh || echo "✅ No hardcoded paths found"
	@echo "✅ All tests passed!"

.PHONY: clean
clean:
	@echo "🧹 Cleaning up generated files..."
	@rm -f config.env
	@rm -f schedule_with_note.sh.backup
	@echo "✅ Cleanup complete"

.PHONY: docs
docs:
	@echo "📚 Opening documentation..."
	@echo "Main documentation is in CLAUDE.md"
	@echo "After setup, key files:"
	@echo "  - config.env: Your user-specific configuration"
	@echo "  - send-claude-message.sh: Send messages to Claude agents"
	@echo "  - schedule_with_note.sh: Schedule orchestrator check-ins"
	@echo ""
	@echo "Core workflow:"
	@echo "  1. Create tmux sessions/windows for workers"
	@echo "  2. Use send-claude-message.sh to communicate"
	@echo "  3. Use schedule_with_note.sh for check-ins"
	@echo "  4. Monitor with native tmux commands"

# Combined setup target that does everything
.PHONY: setup-all
setup-all: config make-scripts-executable update-scripts install-deps test-setup
	@echo ""
	@echo "🎉 Complete setup finished!"
	@echo "Don't forget to:"
	@echo "  source config.env"
	@echo "  # or add 'source $(CURRENT_DIR)/config.env' to your ~/.bashrc or ~/.zshrc"