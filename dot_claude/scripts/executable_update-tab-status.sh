#!/bin/bash
# Ghostty Tab Status Indicator for Claude Code
# Updates the terminal tab title based on Claude Code hook events

# Read JSON input from stdin
INPUT=$(cat)

# Parse hook event name and working directory
HOOK_EVENT=$(echo "$INPUT" | jq -r '.hook_event_name // empty')
CWD=$(echo "$INPUT" | jq -r '.cwd // empty')

# Exit if required fields are missing
if [ -z "$HOOK_EVENT" ] || [ -z "$CWD" ]; then
    exit 0
fi

PROJECT_NAME=$(basename "$CWD")

# Determine status icon based on hook event
case "$HOOK_EVENT" in
    "SessionStart")
        STATUS="⚪"
        ;;
    "UserPromptSubmit")
        STATUS="🟢"
        ;;
    "PreToolUse")
        STATUS="⏳"
        ;;
    "PostToolUse")
        # Check if tool execution was successful
        # Note: jq's // operator returns alternative for both null AND false
        SUCCESS=$(echo "$INPUT" | jq -r 'if .tool_response.success == false then "false" else "true" end')
        if [ "$SUCCESS" = "false" ]; then
            STATUS="🔴"
        else
            STATUS="🟢"
        fi
        ;;
    "Stop"|"SubagentStop")
        STATUS="⚪"
        ;;
    *)
        # Unknown event, do nothing
        exit 0
        ;;
esac

# Update tab title using OSC escape sequence
# OSC 0 sets both icon name and window title
# Output to /dev/tty to ensure it reaches the terminal (not captured by Claude Code)
printf '\033]0;%s %s\007' "$STATUS" "$PROJECT_NAME" > /dev/tty 2>/dev/null || true

exit 0
