#!/bin/bash
ps -eo pid=,comm= --sort=-pcpu | head -n 1 | awk '{print $1, $2}'
