function clone --description 'Clone git repository' --wraps 'git clone'
	git clone $argv || return $status

	for arg in $argv
		if string match --quiet --invert -- '-*' $arg
			if set -fq dst
				set -f dst $arg
				break
			else
				set -f dst (basename $arg .git)
			end
		end
	end

	cd (basename $dst .git)
end
