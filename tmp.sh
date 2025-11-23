command -v whiptail >/dev/null 2>&1 && stat_whiptail="installed" || stat_whiptail="not installed"
command -v dialog   >/dev/null 2>&1 && stat_dialog="installed"   || stat_dialog="not installed"
command -v gum      >/dev/null 2>&1 && stat_gum="installed"      || stat_gum="not installed"


if command -v gum >/dev/null; then  # tui tool chooser if gum already exists
    # Define options with descriptions
    options=(
        "1) whiptail: A lightweight TUI tool (status: $stat_whiptail)"
        "2) dialog: A versatile TUI tool (status: $stat_dialog)"
        "3) gum: A modern TUI tool (status: $stat_gum)"
        "cli) Switch to CLI mode (no dependencies required)"
    )

    # Use gum to display the menu
    choice=$(printf "%s\n" "${options[@]}" | gum choose)

    echo "You selected: $choice"

fi