#!/bin/bash
# Telegram MCP Setup Script
# Usage: ./setup.sh [--check]

set -e

MCP_DIR="${MCP_SERVERS_DIR:-$HOME/.mcp-servers}"
TG_DIR="$MCP_DIR/telegram-mcp"
CONFIG_FILE="${XDG_CONFIG_HOME:-$HOME/.config}/mcporter/mcporter.json"

check_deps() {
    local missing=()
    command -v git >/dev/null 2>&1 || missing+=("git")
    command -v uv >/dev/null 2>&1 || missing+=("uv")
    command -v mcporter >/dev/null 2>&1 || missing+=("mcporter")
    
    if [ ${#missing[@]} -gt 0 ]; then
        echo "❌ Missing dependencies: ${missing[*]}"
        echo ""
        echo "Install with:"
        [[ " ${missing[*]} " =~ " uv " ]] && echo "  curl -LsSf https://astral.sh/uv/install.sh | sh"
        [[ " ${missing[*]} " =~ " mcporter " ]] && echo "  npm i -g mcporter"
        return 1
    fi
    echo "✅ All dependencies installed"
    return 0
}

check_repo() {
    if [ -d "$TG_DIR" ] && [ -f "$TG_DIR/main.py" ]; then
        echo "✅ Repository exists at $TG_DIR"
        return 0
    fi
    echo "❌ Repository not found at $TG_DIR"
    return 1
}

check_env() {
    if [ -f "$TG_DIR/.env" ]; then
        if grep -q "TELEGRAM_API_ID=" "$TG_DIR/.env" && \
           grep -q "TELEGRAM_API_HASH=" "$TG_DIR/.env" && \
           grep -q "TELEGRAM_SESSION_STRING=" "$TG_DIR/.env"; then
            echo "✅ Environment configured"
            return 0
        fi
    fi
    echo "❌ Environment not configured"
    return 1
}

check_mcporter() {
    if mcporter list telegram-mcp >/dev/null 2>&1; then
        echo "✅ mcporter configured"
        return 0
    fi
    echo "❌ mcporter not configured for telegram-mcp"
    return 1
}

status_check() {
    echo "=== Telegram MCP Status ==="
    echo ""
    check_deps || true
    check_repo || true
    check_env || true
    check_mcporter || true
    echo ""
}

install() {
    echo "=== Installing Telegram MCP ==="
    echo ""
    
    # Check dependencies
    if ! check_deps; then
        exit 1
    fi
    
    # Clone repo
    mkdir -p "$MCP_DIR"
    if [ ! -d "$TG_DIR" ]; then
        echo "📥 Cloning repository..."
        git clone https://github.com/6Kmfi6HP/telegram-mcp.git "$TG_DIR"
    else
        echo "📁 Repository already exists, updating..."
        cd "$TG_DIR" && git pull
    fi
    
    # Install Python deps
    echo "📦 Installing Python dependencies..."
    cd "$TG_DIR"
    uv sync
    
    # Check for .env
    if [ ! -f "$TG_DIR/.env" ]; then
        echo ""
        echo "⚠️  No .env file found. You need to:"
        echo ""
        echo "1. Get API credentials from https://my.telegram.org/apps"
        echo ""
        echo "2. Generate session string:"
        echo "   cd $TG_DIR && uv run session_string_generator.py"
        echo ""
        echo "3. Create .env file:"
        echo "   cat > $TG_DIR/.env << EOF"
        echo "TELEGRAM_API_ID=your_api_id"
        echo "TELEGRAM_API_HASH=your_api_hash"
        echo "TELEGRAM_SESSION_STRING=your_session_string"
        echo "EOF"
        echo ""
    fi
    
    # Add to mcporter
    echo "⚙️  Adding to mcporter config..."
    mkdir -p "$(dirname "$CONFIG_FILE")"
    
    if [ -f "$CONFIG_FILE" ]; then
        # Check if already configured
        if grep -q "telegram-mcp" "$CONFIG_FILE"; then
            echo "   Already in mcporter config"
        else
            # Add to existing config using jq if available, else manual
            if command -v jq >/dev/null 2>&1; then
                jq '.mcpServers["telegram-mcp"] = {"command": "uv", "args": ["--directory", "'"$TG_DIR"'", "run", "main.py"]}' "$CONFIG_FILE" > "$CONFIG_FILE.tmp"
                mv "$CONFIG_FILE.tmp" "$CONFIG_FILE"
            else
                echo "   Please manually add telegram-mcp to $CONFIG_FILE"
            fi
        fi
    else
        # Create new config
        cat > "$CONFIG_FILE" << EOF
{
  "mcpServers": {
    "telegram-mcp": {
      "command": "uv",
      "args": ["--directory", "$TG_DIR", "run", "main.py"]
    }
  }
}
EOF
    fi
    
    echo ""
    echo "✅ Installation complete!"
    echo ""
    echo "Test with: mcporter call telegram-mcp.get_me"
}

case "${1:-}" in
    --check|check|status)
        status_check
        ;;
    *)
        install
        ;;
esac
