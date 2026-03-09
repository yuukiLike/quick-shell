#!/bin/bash

taskkill.exe //F //IM chrome.exe //IM chrome.exe 2>/dev/null
sleep 1

rm -rf "$LOCALAPPDATA/Google/Chrome/User Data/Default/Cache"/*
rm -rf "$LOCALAPPDATA/Google/Chrome/User Data/Default/Code Cache"/*
rm -rf "$LOCALAPPDATA/Google/Chrome SxS/User Data/Default/Cache"/*
rm -rf "$LOCALAPPDATA/Google/Chrome SxS/User Data/Default/Code Cache"/*

echo "Done"
