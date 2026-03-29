#!/bin/bash
# Agentic Enterprise Template — Setup Script
# Run this after cloning to initialize your business project

set -e

echo "═══════════════════════════════════════════════════════════"
echo "  🏢 Agentic Enterprise OS — Template Setup"
echo "═══════════════════════════════════════════════════════════"
echo ""

# Check prerequisites
echo "Checking prerequisites..."

if ! command -v git &> /dev/null; then
    echo "✗ git is not installed. Please install git first."
    exit 1
fi
echo "✓ git found"

if ! command -v claude &> /dev/null; then
    echo "✗ Claude Code CLI not found. Install with: npm install -g @anthropic-ai/claude-code"
    echo "  Or visit: https://docs.anthropic.com/en/docs/claude-code"
    exit 1
fi
echo "✓ Claude Code CLI found"

# Check for ECC (Everything Claude Code)
if [ -d "$HOME/.claude/skills" ] || [ -d ".claude/skills" ]; then
    echo "✓ ECC skills directory found"
else
    echo "⚠ ECC skills not detected. Some advanced features may not be available."
    echo "  Install ECC: https://github.com/anthropics/everything-claude-code"
fi

# Initialize git if not already
if [ ! -d ".git" ]; then
    echo ""
    echo "Initializing git repository..."
    git init
    echo "✓ Git initialized"
fi

# Create .env from example if it doesn't exist
if [ ! -f ".env" ] && [ -f ".env.example" ]; then
    cp .env.example .env
    echo "✓ Created .env from .env.example — edit with your values"
fi

# Create output directories
mkdir -p docs/marketing docs/sales docs/finance docs/customer-success docs/product-specs docs/retrospectives docs/metrics
mkdir -p content outreach/drafts outreach/templates operations product support
echo "✓ Created output directories"

# Make hooks executable
chmod +x .claude/hooks/*.sh 2>/dev/null || true
echo "✓ Hooks made executable"

echo ""
echo "═══════════════════════════════════════════════════════════"
echo "  Setup complete!"
echo "═══════════════════════════════════════════════════════════"
echo ""
echo "Next steps:"
echo "  1. Fill out INTAKE.md with your business details"
echo "     (Or use INTAKE_ASSISTANT.md in a Claude chat project)"
echo "  2. Run: claude"
echo "     Tell it: 'You are the CEO. Read CLAUDE.md and start Phase 0.'"
echo "  3. The system will guide you from there."
echo ""
echo "Quick commands once running:"
echo "  /status          — Check all department statuses"
echo "  /research-market — Run market analysis"
echo "  /qualify-leads   — Score prospects against your ICP"
echo "  /draft-outreach  — Generate personalized outreach"
echo "  /review-metrics  — Analyze business metrics"
echo "  /retro           — Run a business retrospective"
echo ""
