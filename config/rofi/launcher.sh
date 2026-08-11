#!/usr/bin/env bash

dir="./themes/"
theme='orange'

## Run
rofi \
    -show drun \
    -theme ${dir}/${theme}.rasi
