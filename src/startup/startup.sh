if [[ -z "$@" ]];then  # default to tui mode if no args
	mode=tui
fi


# arg management

for arg in "$@"; do
	case $arg in
		--help|-h)
			# Display help information
			echo "Usage: $0 [options]"
			echo "Options:"
			echo "  --help, -h        Show this help message"
			echo "  --cli"
			exit 0
			;;
		--cli)
			mode="cli"
			break
			;;
		--gum)   # only dialog, whiptail, gum
			mode="tui"
			tui_tool="gum"
			break
			;;
		--dialog)
			mode="tui"
			tui_tool="dialog"
			break
			;;
		--whiptail)
			mode="tui"
			tui_tool="whiptail"
			break
			;;
		*)
			echo "Unknown argument: $arg"
			echo "Use --help or -h for usage information."
			exit 1
			break
			;;
		
	esac
done

command -v whiptail >/dev/null 2>&1 && stat_whiptail="installed" || stat_whiptail="not installed"
command -v dialog >/dev/null 2>&1 && stat_dialog="installed" || stat_dialog="not installed"
command -v gum >/dev/null 2>&1 && stat_gum="installed" || stat_gum="not installed"

# mode chooser
mode_mng(){
		# Check if gum is installed
		if command -v gum &> /dev/null; then  # tui tool chooser if gum already exists
			# Define options with descriptions
			options=(
				"1) whiptail: A lightweight TUI tool (status: $stat_whiptail)"
				"2) dialog: A versatile TUI tool (status: $stat_dialog)"
				"3) gum: A modern TUI tool (status: $stat_gum)"
				"cli) Switch to CLI mode (no dependencies required)"
			)

			# Use gum to display the menu
			choice=$(printf "%s\n" "${options[@]}" | gum choose)

			# Normalize the choice to match the case logic
			[[ $choice == 1* ]] && choice=1
			[[ $choice == 2* ]] && choice=2
			[[ $choice == 3* ]] && choice=3
			[[ $choice == cli* ]] && choice="cli"
		elif command -v whiptail &> /dev/null; then
			choice=$(whiptail --title "Select TUI Tool" --menu "Choose your preferred TUI tool:" 15 60 4 \
				"1" "whiptail: A lightweight TUI tool (status: $stat_whiptail)" \
				"2" "dialog: A versatile TUI tool (status: $stat_dialog)" \
				"3" "gum: A modern TUI tool (status: $stat_gum)" \
				"cli" "Switch to CLI mode (no dependencies required)" 3>&1 1>&2 2>&3)
		elif command -v dialog &> /dev/null; then
			choice=$(dialog --title "Select TUI Tool" --menu "Choose your preferred TUI tool:" 15 60 4 \
				"1" "whiptail: A lightweight TUI tool (status: $stat_whiptail)" \
				"2" "dialog: A versatile TUI tool (status: $stat_dialog)" \
				"3" "gum: A modern TUI tool (status: $stat_gum)" \
				"cli" "Switch to CLI mode (no dependencies required)" 3>&1 1>&2 2>&3)
		else
			echo "Choose from the options below:"
			echo "1) whiptail: A lightweight TUI tool (status: $stat_whiptail)"
			echo "2) dialog: A versatile TUI tool (status: $stat_dialog)"
			echo "3) gum: A modern TUI tool (status: $stat_gum)"
			echo "cli) Switch to CLI mode (no dependencies required)"
			read -rp "Enter your choice (1/2/3/cli): " choice
		fi
		# Handle the choice
		case $choice in
			1)
				if command -v whiptail &> /dev/null; then
					tui_tool="whiptail"
					return 2
				else
					if prompt_user "You don't have whiptail installed. Want to install it now?"; then
						install_pkg_dynamic "whiptail" install-force
						command -v whiptail >/dev/null 2>&1 || { echo "Installation failed. Switching to CLI mode."; mode="cli"; return 2; }
						tui_tool="whiptail"
						return 2
					else
						mode="cli"
						return 2
					fi
				fi
				;;
			2)
				if command -v dialog &> /dev/null; then
					tui_tool="dialog"
					return 2
				else
					if prompt_user "You don't have dialog installed. Want to install it now?"; then
						install_pkg_dynamic "dialog" install-force
						command -v dialog >/dev/null 2>&1 || { echo "Installation failed. Switching to CLI mode."; mode="cli"; return 2; }
						tui_tool="dialog"
						return 2
					else
						mode="cli"
						return 2
					fi
				fi
				;;
			3)
				if command -v gum &> /dev/null; then
					tui_tool="gum"
					return 2
				else
					if prompt_user "You don't have gum installed. Want to install it now?"; then
						install_pkg_dynamic "gum" install-force
						command -v gum >/dev/null 2>&1 || { echo "Installation failed. Switching to CLI mode."; mode="cli"; return 2; }
						tui_tool="gum"
						return 2
					else
						mode="cli"
						return 2
					fi
				fi
				;;
			cli)
				mode="cli"
				return 2
				;;
			*)
				echo "Invalid choice. Please try again."
				;;
		esac
}


if [[ "$mode" == "tui" && -z "$tui_tool" ]]; then
	mode_mng
fi

# from this point, mode and tui_tool are set
if [[ "$tui_tool" == whiptail ]] && ! command_exists whiptail; then
		prompt_user "You don't have whiptail installed. Want to install it now?" && install_pkg_dynamic "whiptail" install-force
fi
if [[ "$tui_tool" == dialog ]] && ! command_exists dialog; then
		prompt_user "You don't have dialog installed. Want to install it now?" && install_pkg_dynamic "dialog" install-force
fi
if [[ "$tui_tool" == gum ]] && ! command_exists gum; then
		prompt_user "You don't have gum installed. Want to install it now?" && install_pkg_dynamic "gum" install-force
fi

# show selected mode and tool
startup_info(){
    if [[ "$mode" == "tui" && "$tui_tool" == "gum" ]]; then
        if ! command_exists gum; then 
            echo "Gum is not installed. Switching to CLI mode."
            mode="cli"
            return 2
        fi
        gum style --border double --padding "1 2" --margin "1 0" \
            "Mode: $mode" \
            "TUI: $tui_tool"
    elif [[ "$mode" == "tui" && "$tui_tool" == "whiptail" ]]; then
        if ! command_exists whiptail; then 
            echo "Whiptail is not installed. Switching to CLI mode."
            mode="cli"
            return 2
        fi
        whiptail --title "Whiptail Mode" \
            --msgbox "Mode: $mode\nTool: $tui_tool\n" \
            10 60
    elif [[ "$mode" == "tui" && "$tui_tool" == "dialog" ]]; then
        if ! command_exists dialog; then 
            echo "Dialog is not installed. Switching to CLI mode."
            mode="cli"
            return 2
        fi
        dialog --title "Dialog Mode" \
            --msgbox "Mode: $mode\nTool: $tui_tool\n" \
            10 60
    elif [[ "$mode" == "cli" ]]; then
        echo "Mode: $mode"
        echo "Tool: $tui_tool"
        read -n 1 -s -r -p "Press any key to continue..."
    fi
};startup_info

if [ "$?" -eq 2 ]; then
    startup_info
fi