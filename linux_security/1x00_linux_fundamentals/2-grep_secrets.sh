#!/bin/bash
# Find files that contain hardcoded passwords
grep -rl "password =" "$1" 2>/dev/null
