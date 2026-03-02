#!/bin/bash

expected_output="$1"
output="$2"

workdir="_grading_work"
mkdir -p "$workdir"
deadline="2026-02-12 10:00:00 -0600"

while read -r wustl_key; do
	repo_url="https://github.com/CSE2307SP26/${wustl_key}.git"
	student_dir="${workdir}/${wustl_key}"
	
	score=0

	git clone "$repo_url" "$student_dir"
	cd "$student_dir"
	git checkout cipher
	
	commit_before_deadline="$(git rev-list -n 1 --before="$deadline" cipher)"
	if [ -z "$commit_before_deadline" ]; then
        	continue
   	fi

	commit_before_deadline="$(git rev-list -n 1 --before="$deadline" cipher)"

	if [ ! -f Cipher.java ]; then
		continue
	fi
	
	if [ -f "$output" ]; then
		diff -q "$expected_output" "$output"
	        if [ $q -eq 0 ]; then
        		score=1
        	else
            		score=0
        	fi
    	else
        	score=0
    	fi
	
	echo "$wustl_key $score"
done

