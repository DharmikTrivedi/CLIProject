#!/bin/bash

# Extract valid emails: letters/digits before @, letters after @, ending with .com
grep -E '^[A-Za-z0-9]+@[A-Za-z]+\.com$' emails.txt > valid.txt

# Extract invalid emails: everything NOT matching the valid pattern
grep -Ev '^[A-Za-z0-9]+@[A-Za-z]+\.com$' emails.txt > invalid.txt

# Remove duplicates from valid.txt
sort valid.txt | uniq > valid_tmp.txt
mv valid_tmp.txt valid.txt
