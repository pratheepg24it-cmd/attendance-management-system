@echo off
setlocal
set BIN=bin
if not exist data mkdir data
java -cp %BIN% com.ams.ui.Main
