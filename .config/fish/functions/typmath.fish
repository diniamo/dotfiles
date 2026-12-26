function typmath --description 'render typst math notation to a png'
	if [ (count $argv) -gt 1 ]
		set -f format $argv[2]
	else
		set -f format png
	end

	echo "
		#set page(width: auto, height: auto, margin: 5pt)
		\$ $argv[1] \$
	" | typst compile --format $format - -
end
