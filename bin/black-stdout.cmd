@echo off
rem rift-conform reads a formatter's stdout and can't write stdin.
rem black only prints to stdout when it reads stdin, so feed it the file.
black -q - < "%~1"
