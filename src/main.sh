# source/compiling order via make
# - shebang
# - ./src/utils/base.sh  # the first one to be sourced
# - ./src/startup/startup.sh
# - ./src/main.sh   the last one to be sourced

main() {
	while true; do
		local choice
		if [[ "$mode" == "cli" ]]; then
			echo "#########################################################"
			echo "#  CoreChooser - Default Application Chooser [$mode mode] #"
			echo "#########################################################"
			echo ""
			echo "System"
			echo "1) Default Terminal Emulator"
			echo "2) Default Web Browser"
			echo "3) Default File Manager"
			echo ""
			echo " Documents & Media"
			echo "4) Default Text Editor"
			echo "5) Default PDF Viewer"
			echo "6) Default Image Viewer"
			echo "7) Default Music Player"
			echo "8) Default Video Player"
			echo "9) Default Universal Media Player (optional)"
			echo ""
			echo "Other"
			echo "a) About"
			echo "s) Settings"
			echo "h) Help"
			echo "x) Exit"
			read -p "Please enter your choice: " choice

		elif [[ "$mode" == "tui" && "$tui_tool" == "gum" ]]; then
			# gum-based TUI menu
			choice=$(gum choose  --header="CoreChooser - Select an Option" \
				"1) Default Terminal Emulator" \
				"2) Default Web Browser" \
				"3) Default File Manager" \
				"4) Default Text Editor" \
				"5) Default PDF Viewer" \
				"6) Default Image Viewer" \
				"7) Default Music Player" \
				"8) Default Video Player" \
				"9) Default Universal Media Player (optional)" \
				"a) About" \
				"s) Settings" \
				"h) Help" \
				"x) Exit")

			if [[ "$?" -ne 0 ]]; then
				# User cancelled the gum menu
				break
			fi

		elif [[ "$mode" == "tui" && "$tui_tool" == "dialog" ]]; then
			# dialog-based TUI menu
			choice=$(dialog --title "CoreChooser - Select an Option" --menu "Choose an option:" 20 60 15 \
				"1" "Default Terminal Emulator" \
				"2" "Default Web Browser" \
				"3" "Default File Manager" \
				"4" "Default Text Editor" \
				"5" "Default PDF Viewer" \
				"6" "Default Image Viewer" \
				"7" "Default Music Player" \
				"8" "Default Video Player" \
				"9" "Default Universal Media Player (optional)" \
				"a" "About" \
				"s" "Settings" \
				"h" "Help" \
				"x" "Exit" 3>&1 1>&2 2>&3)
			if [[ "$?" -ne 0 ]]; then
				# User cancelled the dialog menu
				break
			fi
				
		elif [[ "$mode" == "tui" && "$tui_tool" == "whiptail" ]]; then
			# whiptail-based TUI menu
			choice=$(whiptail --title "CoreChooser - Select an Option" --menu "Choose an option:" 20 60 15 \
				"1" "Default Terminal Emulator" \
				"2" "Default Web Browser" \
				"3" "Default File Manager" \
				"4" "Default Text Editor" \
				"5" "Default PDF Viewer" \
				"6" "Default Image Viewer" \
				"7" "Default Music Player" \
				"8" "Default Video Player" \
				"9" "Default Universal Media Player (optional)" \
				"a" "About" \
				"s" "Settings" \
				"h" "Help" \
				"x" "Exit" 3>&1 1>&2 2>&3)
			if [[ "$?" -ne 0 ]]; then
				# User cancelled the whiptail menu
				break
			fi
		fi

		#case $choice in
		#	1)
		#		#choose_terminal
		#		;;
		#	2)
		#		#choose_browser
		#		;;
		#	3)
		#		#choose_file_manager
		#		;;
		#	4)
		#		#choose_text_editor
		#		;;
		#	5)
		#		#choose_pdf_viewer
		#		;;
		#	6)
		#		#choose_image_viewer
		#		;;
		#	7)
		#		#choose_music_player
		#		;;
		#	8)
		#		#choose_video_player
		#		;;
		#	9)
		#		#choose_universal_media_player
		#		;;
		#	a|A)
		#		#show_about
		#		;;
		#	s|S)
		#		#open_settings
		#		;;
		#	h|H)
		#		#show_help
		#		;;
		#	x|X)
		#		echo "Exiting CoreChooser. Goodbye!"
		#		break
		#		;;
		#	*)
		#		echo "Invalid choice. Please try again."
		#		;;
		#esac
	done
};main